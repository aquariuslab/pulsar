#!/usr/bin/env node
/**
 * pulsar — sovereign nested kinetic pod cli (zero dependencies)
 *
 * executes the native iso c11 binary (bin/pulsar) or the freestanding
 * zero-import wasm module (wasm/pulsar.wasm). fails closed if both are absent.
 */

import { execFileSync } from "node:child_process";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import {
  default_sovereign_message,
  form_decode_exit,
  form_encode_entrance,
  form_verify_unfold,
  render_form_svg,
  run_acoustic_proof,
  run_bench,
  run_pod_proof,
  run_qbit_proof,
  run_slope,
  run_swirl_4d,
  run_verify,
  run_zkqx_exchange,
} from "../src/index.mjs";

const here = path.dirname(fileURLToPath(import.meta.url));
const rootDir = path.resolve(here, "..");
const nativeBin = path.join(rootDir, "bin", "pulsar");

function parse_args(argv) {
  const args = argv.slice(2);
  let cmd = "verify";
  let scale = 100;
  let ticks = 10000;
  let members = 24;
  let depth = 42;
  let turns = 8;
  let ticksExplicit = false;
  let sx = "0x7c452f5949969fa6";
  let sy = "0x36414b3d5c5991ff";
  let sz = "0xb48e40da646be423";
  let sw = "0x4d1bea74b4c9d30a";
  let sa = 10000003;
  let sb = -7000001;
  let so = 10000001;
  let msg = "";
  let useWasm = false;
  let jsonCompact = false;

  const positional = [];
  for (let i = 0; i < args.length; i++) {
    const a = args[i];
    if (a === "--scale" && i + 1 < args.length) scale = Number(args[++i]);
    else if ((a === "--ticks" || a === "--iters") && i + 1 < args.length) { ticks = Number(args[++i]); ticksExplicit = true; }
    else if (a === "--turns" && i + 1 < args.length) turns = Number(args[++i]);
    else if (a === "--sx" && i + 1 < args.length) sx = args[++i];
    else if (a === "--sy" && i + 1 < args.length) sy = args[++i];
    else if (a === "--sz" && i + 1 < args.length) sz = args[++i];
    else if (a === "--sw" && i + 1 < args.length) sw = args[++i];
    else if (a === "--sa" && i + 1 < args.length) sa = Number(args[++i]);
    else if (a === "--sb" && i + 1 < args.length) sb = Number(args[++i]);
    else if (a === "--so" && i + 1 < args.length) so = Number(args[++i]);
    else if (a === "--members" && i + 1 < args.length) members = Number(args[++i]);
    else if (a === "--depth" && i + 1 < args.length) depth = Number(args[++i]);
    else if (a === "--msg" && i + 1 < args.length) msg = args[++i];
    else if (a === "--wasm") useWasm = true;
    else if (a === "--json") jsonCompact = true;
    else if (a === "-h" || a === "--help") cmd = "help";
    else positional.push(a);
  }
  if (cmd !== "help" && positional.length > 0) {
    cmd = positional[0].toLowerCase();
  }
  return { cmd, arg1: positional[1] || "", scale, ticks, ticksExplicit, turns, sx, sy, sz, sw, sa, sb, so, members, depth, msg, useWasm, jsonCompact };
}

function has_native() {
  try {
    fs.accessSync(nativeBin, fs.constants.X_OK);
    return true;
  } catch {
    return false;
  }
}

function emit(obj, compact) {
  console.log(compact ? JSON.stringify(obj) : JSON.stringify(obj, null, 2));
}

function print_help() {
  console.log(`pulsar: sovereign nested kinetic pod engine on softerspace, pbit, and highwayman grp1

usage:
  pulsar verify [--scale n] [--wasm] [--json]
  pulsar bench [--ticks n] [--wasm] [--json]
  pulsar slope [--scale n] [--wasm] [--json]
  pulsar pod-proof [--members n] [--depth d] [--ticks t] [--msg text] [--wasm] [--json]
  pulsar form-encode <text> [--wasm] [--json]
  pulsar form-decode <plate-hex> [--wasm] [--json]
  pulsar form-verify <plate-hex> [--json]
  pulsar form-svg <text>`);
}

function main() {
  const opts = parse_args(process.argv);
  if (opts.cmd === "help") {
    print_help();
    return;
  }

  const supported = [
    "verify", "selftest", "bench", "slope", "pod-proof", "acoustic-proof", "swirl-4d",
    "qbit-proof", "zkqx-exchange",
    "form-encode", "form-decode", "form-verify", "form-svg",
  ];
  if (!supported.includes(opts.cmd)) {
    console.error(`unknown command: ${opts.cmd}`);
    process.exit(2);
  }

  try {
    if (opts.cmd === "form-svg") {
      const plate = form_encode_entrance(opts.arg1 || opts.msg || default_sovereign_message);
      process.stdout.write(render_form_svg(plate) + "\n");
      return;
    }
    if (opts.cmd === "form-verify") {
      const raw = Buffer.from(opts.arg1, "hex");
      const res = form_verify_unfold(raw);
      emit(res, opts.jsonCompact);
      if (!res.ok) process.exit(1);
      return;
    }

    if (!opts.useWasm && has_native()) {
      const cli = [opts.cmd];
      if (opts.cmd === "bench") cli.push("--ticks", String(opts.ticks));
      else if (opts.cmd === "verify" || opts.cmd === "selftest" || opts.cmd === "slope") {
        cli.push("--scale", String(opts.scale));
      } else if (opts.cmd === "acoustic-proof") {
        cli.push("--turns", String(opts.arg1 ? Number(opts.arg1) : opts.turns));
      } else if (opts.cmd === "swirl-4d") {
        cli.push("--ticks", String(opts.ticksExplicit ? opts.ticks : 64), "--sx", opts.sx, "--sy", opts.sy, "--sz", opts.sz, "--sw", opts.sw);
      } else if (opts.cmd === "qbit-proof") {
        cli.push("--sa", String(opts.sa), "--sb", String(opts.sb), "--so", String(opts.so));
      } else if (opts.cmd === "zkqx-exchange") {
        if (opts.msg || opts.arg1) cli.push("--msg", opts.msg || opts.arg1);
      } else if (opts.cmd === "pod-proof") {
        cli.push("--members", String(opts.members), "--depth", String(opts.depth), "--ticks", String(opts.ticks));
        if (opts.msg || opts.arg1) cli.push("--msg", opts.msg || opts.arg1);
      } else if (opts.cmd === "form-encode") {
        cli.push(opts.arg1 || opts.msg || default_sovereign_message);
      } else if (opts.cmd === "form-decode") {
        cli.push(opts.arg1);
      }
      const raw = execFileSync(nativeBin, cli, { encoding: "utf8" }).trim();
      if (opts.jsonCompact) console.log(raw);
      else emit(JSON.parse(raw), false);
      return;
    }

    if (opts.cmd === "verify" || opts.cmd === "selftest") {
      const rep = run_verify(opts.scale);
      emit(rep, opts.jsonCompact);
      if (rep.status !== "pass") process.exit(1);
      return;
    }
    if (opts.cmd === "bench") {
      const rep = run_bench(opts.ticks);
      emit(rep, opts.jsonCompact);
      return;
    }
    if (opts.cmd === "slope") {
      const rep = run_slope(opts.scale);
      emit(rep, opts.jsonCompact);
      return;
    }
    if (opts.cmd === "acoustic-proof") {
      const rep = run_acoustic_proof(opts.arg1 ? Number(opts.arg1) : opts.turns);
      emit(rep, opts.jsonCompact);
      if (rep.status !== "pass") process.exit(1);
      return;
    }
    if (opts.cmd === "swirl-4d") {
      const rep = run_swirl_4d({
        ticks: opts.ticksExplicit ? opts.ticks : 64,
        sx: BigInt(opts.sx),
        sy: BigInt(opts.sy),
        sz: BigInt(opts.sz),
        sw: BigInt(opts.sw),
      });
      emit(rep, opts.jsonCompact);
      if (rep.status !== "pass") process.exit(1);
      return;
    }
    if (opts.cmd === "qbit-proof") {
      const rep = run_qbit_proof({ sa: opts.sa, sb: opts.sb, so: opts.so });
      emit(rep, opts.jsonCompact);
      if (rep.status !== "pass") process.exit(1);
      return;
    }
    if (opts.cmd === "zkqx-exchange") {
      const rep = run_zkqx_exchange({ message: opts.msg || opts.arg1 || "" });
      emit(rep, opts.jsonCompact);
      if (rep.status !== "pass") process.exit(1);
      return;
    }
    if (opts.cmd === "pod-proof") {
      const rep = run_pod_proof({
        members: opts.members,
        depth: opts.depth,
        ticks: opts.ticks,
        message: opts.msg || opts.arg1 || default_sovereign_message,
      });
      emit(rep, opts.jsonCompact);
      if (rep.status !== "pass") process.exit(1);
      return;
    }
    if (opts.cmd === "form-encode") {
      const text = opts.arg1 || opts.msg || default_sovereign_message;
      const plate = form_encode_entrance(text);
      emit({
        status: "pass",
        backend: "wasm32-simd128",
        magic: "grp1",
        payload_bytes: Buffer.byteLength(text),
        plate_bytes: plate.length,
        plate_hex: Buffer.from(plate).toString("hex"),
      }, opts.jsonCompact);
      return;
    }
    if (opts.cmd === "form-decode") {
      const raw = Buffer.from(opts.arg1, "hex");
      const res = form_decode_exit(raw);
      emit({
        status: "pass",
        backend: "wasm32-simd128",
        magic: "grp1",
        point_count: res.report.point_count,
        ring_count: res.report.ring_count,
        finders_verified: res.report.finders_verified,
        rs_healed_shards: res.report.rs_healed_shards,
        payload_bytes: res.bytes.length,
        text: res.text,
      }, opts.jsonCompact);
      return;
    }
  } catch (err) {
    console.error(String(err.message || err).toLowerCase());
    process.exit(1);
  }
}

main();
