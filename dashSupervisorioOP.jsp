<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" isELIgnored="false"%>
<%@ page import="java.util.*" %>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c" %>
<%@ taglib prefix="snk" uri="/WEB-INF/tld/sankhyaUtil.tld" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
<snk:load/>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Syntech - Gest&#227;o de produ&#231;&#227;o, servi&#231;os e seguran&#231;a</title>
<style>
:root{--acc:#F57F26;--acc2:#F57F2622;--y:#FFF200;--rd:#DD0021;--r:12px;--fs:1}
html[data-theme=dark]{--bg:#0c0d10;--bg2:#111317;--pn:#17191e;--pn2:#1e2128;--ln:#2a2e37;--tx:#e6edf6;--mu:#8c9ab0;--sh:0 8px 30px #0008}
html[data-theme=light]{--bg:#f7f5f2;--bg2:#fbfaf8;--pn:#fff;--pn2:#fdf8f3;--ln:#ece6de;--tx:#1f1f22;--mu:#76716b;--sh:0 10px 28px #f57f2626}
*{box-sizing:border-box}
html,body{margin:0;height:100%}
body{background:var(--bg);color:var(--tx);font:calc(13px*var(--fs))/1.4 "Inter","Segoe UI",system-ui,-apple-system,Roboto,Arial,sans-serif;overflow:hidden}
button,input,select{font:inherit;color:inherit}
.app{display:flex;flex-direction:column;height:100vh}
/* topo */
.top{display:flex;align-items:center;gap:14px;padding:10px 18px;background:var(--pn);border-bottom:1px solid var(--ln);position:relative}
.top:after{content:"";position:absolute;left:0;right:0;bottom:-1px;height:3px;background:linear-gradient(90deg,var(--rd),var(--acc) 30%,var(--y) 60%,transparent 90%)}
.logoBox{display:flex;align-items:center;padding:4px 10px;border-radius:10px;background:#16181d;border:1px solid #2a2e37}
html[data-theme=dark] .logoBox{background:none;border-color:transparent;padding:0}
.brand{display:flex;align-items:center;gap:12px;min-width:0}
.logo{height:40px;max-width:190px;object-fit:contain;display:block}
.logoTxt{width:38px;height:38px;border-radius:10px;background:var(--acc);display:grid;place-items:center;color:#fff;font-weight:800;letter-spacing:.5px;box-shadow:0 0 0 4px var(--acc2)}
.ttl{font-weight:800;font-size:1.15em;white-space:nowrap;letter-spacing:.01em}.ttl b{color:var(--acc)}
.sub{color:var(--mu);font-size:.85em;white-space:nowrap}
.views{display:flex;background:var(--bg2);border:1px solid var(--ln);border-radius:10px;padding:3px;margin-left:14px}
.top .views{margin-left:0}
.views button{border:0;background:none;padding:6px 12px;border-radius:7px;cursor:pointer;color:var(--mu);display:flex;gap:6px;align-items:center;font-weight:600}
.views button.on{background:var(--acc);color:#fff;box-shadow:0 2px 10px color-mix(in srgb,var(--acc) 40%,transparent)}
.sp{flex:1}
.live{display:flex;align-items:center;gap:8px;color:var(--mu);font-size:.85em;white-space:nowrap}
.dot{width:8px;height:8px;border-radius:50%;background:#22c55e;box-shadow:0 0 0 0 #22c55e88;animation:pulse 2s infinite}
.dot.demo{background:var(--y);box-shadow:0 0 0 0 #fff20088}
@keyframes pulse{70%{box-shadow:0 0 0 8px #0000}100%{box-shadow:0 0 0 0 #0000}}
.clock{font-variant-numeric:tabular-nums;font-weight:700;color:var(--tx);font-size:1.05em}
.ib{border:1px solid var(--ln);background:var(--pn2);border-radius:9px;height:34px;min-width:34px;padding:0 10px;display:inline-flex;align-items:center;justify-content:center;gap:6px;cursor:pointer;color:var(--tx);white-space:nowrap}
.ib:hover{border-color:var(--acc)}
.ib.pri{background:var(--acc);border-color:var(--acc);color:#fff;font-weight:600}
svg.i{width:16px;height:16px;fill:none;stroke:currentColor;stroke-width:2;stroke-linecap:round;stroke-linejoin:round;flex:none}
/* filtros */
.fbar{display:flex;align-items:center;gap:8px;padding:10px 18px;flex-wrap:wrap;border-bottom:1px solid var(--ln);background:var(--bg2)}
.srch{position:relative;flex:0 1 300px}
.srch input{width:100%;height:34px;border-radius:9px;border:1px solid var(--ln);background:var(--pn);padding:0 10px 0 32px;outline:none}
.srch input:focus{border-color:var(--acc);box-shadow:0 0 0 3px var(--acc2)}
.srch svg{position:absolute;left:10px;top:9px;color:var(--mu)}
.sel{height:34px;border-radius:9px;border:1px solid var(--ln);background:var(--pn);padding:0 8px;outline:none}
.chips{display:flex;gap:6px;flex-wrap:wrap}
.chip{border:1px solid var(--ln);background:var(--pn);border-radius:20px;padding:4px 10px 4px 8px;cursor:pointer;display:flex;align-items:center;gap:6px;font-size:.88em;color:var(--mu);user-select:none}
.chip i{width:8px;height:8px;border-radius:50%;display:block}
.chip.on{color:var(--tx);border-color:currentColor;background:var(--pn2)}
.chip b{font-weight:700;color:var(--tx)}
.tg{display:flex;align-items:center;gap:6px;color:var(--mu);cursor:pointer;user-select:none;font-size:.9em}
.tg input{accent-color:var(--acc)}
/* KPIs */
.kpis{display:grid;grid-template-columns:repeat(auto-fit,minmax(150px,1fr));gap:10px;padding:12px 18px 0}
.kpi{background:var(--pn);border:1px solid var(--ln);border-radius:var(--r);padding:11px 14px;position:relative;overflow:hidden;cursor:default}
.kpi.ck{cursor:pointer}.kpi.ck:hover{border-color:var(--acc)}
.kpi .l{color:var(--mu);font-size:.78em;text-transform:uppercase;letter-spacing:.06em;font-weight:600}
.kpi .v{font-size:1.65em;font-weight:800;margin-top:2px;font-variant-numeric:tabular-nums;white-space:nowrap}
.kpi .s{color:var(--mu);font-size:.8em}
.kpi:before{content:"";position:absolute;left:0;top:0;bottom:0;width:3px;background:var(--kc,var(--acc))}
.kpi:after{content:"";position:absolute;right:-30px;top:-30px;width:90px;height:90px;border-radius:50%;background:radial-gradient(circle,color-mix(in srgb,var(--kc) 18%,transparent),transparent 70%)}
/* corpo */
.main{flex:1;min-height:0;padding:12px 18px 14px;display:flex;flex-direction:column}
.empty{margin:auto;text-align:center;color:var(--mu);max-width:420px}
.empty h3{color:var(--tx);margin:.4em 0}
/* kanban */
.kb{display:flex;gap:12px;overflow-x:auto;flex:1;min-height:0;padding-bottom:6px}
.col{flex:0 0 var(--cw,300px);display:flex;flex-direction:column;background:var(--bg2);border:1px solid var(--ln);border-radius:var(--r);min-height:0}
.col.min{flex:0 0 48px}
.col.min .cb,.col.min .ch .cm,.col.min .ch .cn{display:none}
.col.min .ch{writing-mode:vertical-rl;height:100%;justify-content:flex-start}
.ch{display:flex;align-items:center;gap:8px;padding:10px 12px;border-bottom:1px solid var(--ln);cursor:pointer;user-select:none}
.ch .bar{width:4px;height:18px;border-radius:3px;background:var(--sc)}
.ch .cn{font-weight:700;letter-spacing:.02em;text-transform:uppercase;font-size:.85em;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.ch .ct{margin-left:auto;background:var(--pn);border:1px solid var(--ln);border-radius:20px;padding:1px 9px;font-weight:700;font-size:.85em}
.cm{color:var(--mu);font-size:.78em;display:block}
.it td:nth-child(3){white-space:normal;min-width:240px;max-width:none}
.cb{overflow-y:auto;padding:8px;display:flex;flex-direction:column;gap:8px;flex:1}
.card{background:var(--pn);border:1px solid var(--ln);border-radius:10px;padding:10px 11px;cursor:pointer;position:relative;transition:transform .12s,box-shadow .12s,border-color .12s;border-left:3px solid var(--sc)}
.card:hover{transform:translateY(-1px);box-shadow:var(--sh);border-color:var(--acc)}
.card .r1{display:flex;align-items:center;gap:8px}
.op{font-weight:800;font-variant-numeric:tabular-nums}
.age{margin-left:auto;font-size:.75em;font-weight:700;padding:2px 7px;border-radius:20px;background:var(--pn2);color:var(--mu);white-space:nowrap}
.age.w{background:#facc1526;color:#e6b800}.age.c{background:#dd002126;color:#ff3b55}
.age.c:before{content:"";display:inline-block;width:6px;height:6px;border-radius:50%;background:#ff3b55;margin-right:5px;animation:blink 1s infinite}
@keyframes blink{50%{opacity:.2}}
.pa{margin:6px 0 4px;font-weight:600;font-size:.92em;line-height:1.3;display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden}
.pa small{color:var(--mu);font-weight:500}
.meta{display:flex;flex-wrap:wrap;gap:4px 10px;color:var(--mu);font-size:.8em}
.meta span{display:flex;align-items:center;gap:4px}
.meta svg.i{width:12px;height:12px}
.obs{margin-top:6px;font-size:.8em;color:var(--mu);background:var(--pn2);border-radius:6px;padding:5px 7px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.more{border:1px dashed var(--ln);background:none;border-radius:8px;padding:7px;color:var(--mu);cursor:pointer}
html[data-dens=compact] .card{padding:7px 9px}html[data-dens=compact] .pa{-webkit-line-clamp:1;margin:3px 0 2px}html[data-dens=compact] .obs{display:none}
/* grade */
.gw{flex:1;min-height:0;overflow:auto;background:var(--pn);border:1px solid var(--ln);border-radius:var(--r)}
table.g{border-collapse:separate;border-spacing:0;width:100%;font-variant-numeric:tabular-nums}
.g th{position:sticky;top:0;background:var(--pn2);text-align:left;font-size:.78em;text-transform:uppercase;letter-spacing:.05em;color:var(--mu);padding:9px 10px;border-bottom:1px solid var(--ln);cursor:pointer;white-space:nowrap;user-select:none;z-index:1}
.g th.n,.g td.n{text-align:right}
.g th.s{color:var(--acc)}
.g td{padding:8px 10px;border-bottom:1px solid var(--ln);white-space:nowrap;max-width:380px;overflow:hidden;text-overflow:ellipsis}
html[data-dens=compact] .g td{padding:4px 10px}
.g tbody tr{cursor:pointer}.g tbody tr:hover td{background:var(--acc2)}
.st{display:inline-flex;align-items:center;gap:6px;padding:2px 9px;border-radius:20px;font-size:.8em;font-weight:700;background:color-mix(in srgb,var(--sc) 18%,transparent);color:var(--sc);white-space:nowrap}
.st:before{content:"";width:6px;height:6px;border-radius:50%;background:var(--sc)}
/* painel */
.pnl{flex:1;min-height:0;overflow:auto;display:grid;grid-template-columns:1.4fr 1fr;grid-auto-rows:min-content;gap:12px}
.box{background:var(--pn);border:1px solid var(--ln);border-radius:var(--r);padding:14px 16px;min-width:0}
.box h4{margin:0 0 10px;font-size:.8em;text-transform:uppercase;letter-spacing:.07em;color:var(--mu);display:flex;align-items:center;gap:8px}
.full{grid-column:1/-1}
.flow{display:flex;align-items:stretch;gap:0;overflow-x:auto;padding:4px 2px 8px}
.stn{flex:1 1 0;min-width:150px;background:var(--pn2);border:1px solid var(--ln);border-radius:12px;padding:12px 14px;cursor:pointer;position:relative;border-top:3px solid var(--sc);transition:border-color .15s}
.stn:hover{border-color:var(--sc)}
.stn .n{font-size:2.3em;font-weight:800;line-height:1.1;font-variant-numeric:tabular-nums}
.stn .nm{font-size:.78em;font-weight:700;text-transform:uppercase;letter-spacing:.05em;color:var(--sc)}
.stn .x{color:var(--mu);font-size:.78em;margin-top:4px}
.stn .lamp{position:absolute;right:12px;top:12px;width:10px;height:10px;border-radius:50%;background:var(--sc);box-shadow:0 0 10px var(--sc)}
.stn .lamp.alr{background:#ff3b55;box-shadow:0 0 12px #ff3b55;animation:blink 1s infinite}
.pipe{flex:0 0 34px;display:flex;align-items:center;justify-content:center;position:relative}
.pipe:before{content:"";position:absolute;left:4px;right:4px;height:4px;border-radius:2px;background:repeating-linear-gradient(90deg,var(--acc) 0 8px,var(--y) 8px 10px,transparent 10px 14px);background-size:28px 4px;animation:flowmv 1s linear infinite;opacity:.8}
@keyframes flowmv{to{background-position:28px 0}}
.alr-l{display:flex;flex-direction:column;gap:6px;max-height:330px;overflow:auto}
.alr-i{display:grid;grid-template-columns:62px 1fr auto;gap:8px;align-items:center;padding:7px 9px;border-radius:8px;background:var(--pn2);cursor:pointer;border-left:3px solid var(--sc)}
.alr-i:hover{outline:1px solid var(--acc)}
.alr-i .d{white-space:nowrap;overflow:hidden;text-overflow:ellipsis;font-size:.88em}
.hb{display:grid;grid-template-columns:minmax(120px,1.6fr) 3fr 40px;gap:8px;align-items:center;margin:5px 0;font-size:.85em}
.hb .t{white-space:nowrap;overflow:hidden;text-overflow:ellipsis;color:var(--mu)}
.hb .b{height:10px;border-radius:6px;background:var(--pn2);overflow:hidden}
.hb .b i{display:block;height:100%;border-radius:6px;background:var(--acc)}
.hb .v{text-align:right;font-weight:700}
/* drawer */
.ov{position:fixed;inset:0;background:#0007;backdrop-filter:blur(2px);opacity:0;pointer-events:none;transition:opacity .2s;z-index:40}
.ov.on{opacity:1;pointer-events:auto}
.dr{position:fixed;top:0;right:0;bottom:0;width:min(940px,96vw);background:var(--pn);border-left:1px solid var(--ln);box-shadow:var(--sh);transform:translateX(105%);transition:transform .25s cubic-bezier(.2,.8,.2,1);z-index:50;display:flex;flex-direction:column}
.dr.on{transform:none}
.dh{padding:16px 20px;border-bottom:1px solid var(--ln);display:flex;align-items:center;gap:12px}
.dh h2{margin:0;font-size:1.35em}
.db{flex:1;overflow:auto;padding:16px 20px}
.fg{display:grid;grid-template-columns:repeat(auto-fill,minmax(170px,1fr));gap:10px}
.fd{background:var(--pn2);border:1px solid var(--ln);border-radius:9px;padding:8px 10px;min-width:0}
.fd .l{font-size:.72em;color:var(--mu);text-transform:uppercase;letter-spacing:.05em;font-weight:600}
.fd .v{font-weight:600;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.fd.w2{grid-column:span 2}
.sec{margin:18px 0 8px;font-size:.8em;text-transform:uppercase;letter-spacing:.07em;color:var(--mu);font-weight:700;display:flex;align-items:center;gap:8px}
.sec:after{content:"";flex:1;height:1px;background:var(--ln)}
.tl{display:flex;gap:0;margin:6px 0 2px}
.tl div{flex:1;text-align:center;font-size:.72em;color:var(--mu);position:relative;padding-top:16px}
.tl div:before{content:"";position:absolute;top:4px;left:50%;width:10px;height:10px;margin-left:-5px;border-radius:50%;background:var(--ln);z-index:1}
.tl div:after{content:"";position:absolute;top:8px;left:-50%;right:50%;height:2px;background:var(--ln)}
.tl div:first-child:after{display:none}
.tl div.ok{color:var(--tx);font-weight:700}.tl div.ok:before{background:var(--sc);box-shadow:0 0 0 3px color-mix(in srgb,var(--sc) 30%,transparent)}.tl div.ok:after{background:var(--sc)}
/* tema claro TW */
html[data-theme=light] .top{background:#fff;box-shadow:0 1px 0 var(--ln)}
html[data-theme=light] .fbar{background:#fff}
html[data-theme=light] .views{background:#f5f1ec}
html[data-theme=light] .views button:not(.on){color:#5f5a54}
html[data-theme=light] .col{background:linear-gradient(180deg,#fff4ea 0,#f6f2ed 140px);border-color:#efe4d8}
html[data-theme=light] .ch{background:#fff;border-radius:var(--r) var(--r) 0 0}
html[data-theme=light] .card{box-shadow:0 1px 3px #0000000d}
html[data-theme=light] .card:hover{box-shadow:var(--sh)}
html[data-theme=light] .kpi{box-shadow:0 1px 3px #0000000a;background:linear-gradient(135deg,#fff 60%,color-mix(in srgb,var(--kc) 9%,#fff))}
html[data-theme=light] .kpi:after{display:none}
html[data-theme=light] .obs{background:#faf6f1}
html[data-theme=light] .st,html[data-theme=light] .stn .nm,html[data-theme=light] .fo-t{color:color-mix(in srgb,var(--sc) 72%,#000)}
html[data-theme=light] .chip.on{color:color-mix(in srgb,currentColor 75%,#000)!important}
html[data-theme=light] .age.w,html[data-theme=light] .fo-k.w b{color:#a77a00}
html[data-theme=light] .age.c,html[data-theme=light] .fo-k.c b{color:#c4001d}
html[data-theme=light] .fx-t em,html[data-theme=light] .demo-b{color:#8a6d00;background:#fff4b3}
html[data-theme=light] .fx-i.nx .fx-n{border-color:#e6b800;color:#a77a00}
html[data-theme=light] .mf i.nx{background:#f5c400}
html[data-theme=light] .dr{background:#fff}
html[data-theme=light] .fx-r,html[data-theme=light] .fd,html[data-theme=light] .stn{background:#fdf9f5}
html[data-theme=light] .g th{background:#fdf6ef}
html[data-theme=light] .ov{background:#2b1a0a40}
html[data-theme=light] .toast{background:#1f1f22;color:#fff}
html[data-theme=light] .ib:hover{background:#fff4ea}
/* tudo em uma tela */
html[data-fit="1"] .kb{overflow-x:hidden}
html[data-fit="1"] .col{flex:1 1 0;min-width:0}
html[data-fit="1"] .col.min{flex:0 0 44px}
html[data-fit="1"] .card .meta{gap:2px 8px}
html[data-fit="1"] .card .meta span{white-space:nowrap}
html[data-fit="1"] .ch .cn{font-size:.8em}
.kpis{grid-template-columns:repeat(auto-fit,minmax(130px,1fr))}
.kpi{padding:8px 12px}.kpi .v{font-size:1.45em;margin-top:0}
/* foco/ciclo */
.ib.cyc{border-radius:20px;height:30px;font-weight:700;font-size:.85em}.ib.cyc.on{background:var(--acc);border-color:var(--acc);color:#fff}
.fo{flex:1;min-height:0;display:flex;flex-direction:column;gap:10px}
.fo-h{display:flex;align-items:center;gap:22px;flex-wrap:wrap;background:var(--pn);border:1px solid var(--ln);border-left:5px solid var(--sc);border-radius:var(--r);padding:12px 18px}
.fo-dot{width:14px;height:14px;border-radius:50%;background:var(--sc);box-shadow:0 0 14px var(--sc);animation:blink 2s infinite}
.fo-l{font-size:.72em;color:var(--mu);text-transform:uppercase;letter-spacing:.07em;font-weight:700}
.fo-t{font-size:1.7em;font-weight:800;color:var(--sc);line-height:1.1}
.fo-k{display:flex;flex-direction:column}.fo-k b{font-size:1.45em;font-variant-numeric:tabular-nums}.fo-k span{font-size:.75em;color:var(--mu);text-transform:uppercase;letter-spacing:.05em}
.fo-k.w b{color:#e6b800}.fo-k.c b{color:#ff3b55}
.fo-nx{margin-left:auto;display:flex;gap:6px;align-items:center}.fo-nx i{width:10px;height:10px;border-radius:50%;opacity:.35}.fo-nx i.on{opacity:1;width:26px;border-radius:6px}
.cy-bar{height:3px;background:var(--ln);border-radius:3px;overflow:hidden}.cy-bar i{display:block;height:100%;width:0;background:linear-gradient(90deg,var(--acc),var(--y));animation:cyc linear forwards}
@keyframes cyc{to{width:100%}}
.fo-g{flex:1;min-height:0;overflow:auto;display:grid;grid-template-columns:repeat(auto-fill,minmax(var(--cw,300px),1fr));gap:10px;align-content:start}
.fo-g .card{--sc:inherit}
html.tv .fbar{display:flex}html.tv .fbar .srch,html.tv #fper,html.tv #femp,html.tv #fdi,html.tv #fdf,html.tv .fbar .tg,html.tv #bCsv{display:none}
/* fluxo */
.mf{display:flex;align-items:center;gap:3px;margin-top:7px}

.mf span{margin-left:6px;font-size:.74em;color:var(--mu);white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.fx-r{display:flex;flex-wrap:wrap;gap:10px 22px;background:var(--pn2);border:1px solid var(--ln);border-radius:12px;padding:12px 14px;margin-bottom:10px}
.fx-r .l,.l2{font-size:.72em;color:var(--mu);text-transform:uppercase;letter-spacing:.05em;font-weight:600}
.fx-r .v{font-weight:800;font-size:1.05em}
.l2{margin:14px 0 4px}
.pb{height:6px;border-radius:4px;background:var(--ln);margin-top:5px;overflow:hidden}.pb i{display:block;height:100%;background:linear-gradient(90deg,var(--acc),var(--y))}
.fx-w{display:flex;gap:8px;align-items:flex-start;background:#dd002118;border:1px solid #dd002155;color:var(--tx);border-radius:10px;padding:9px 12px;margin-bottom:8px;font-size:.92em}.fx-w svg{color:#ff3b55;margin-top:2px}
.fx{display:flex;flex-direction:column;position:relative;margin-top:4px}
.fx-i{display:flex;gap:12px;position:relative;padding-bottom:12px}
.fx-i:not(:last-child):before{content:"";position:absolute;left:13px;top:28px;bottom:0;width:2px;background:var(--ln)}
.fx-i.ok:not(:last-child):before{background:var(--acc)}
.fx-n{flex:0 0 28px;height:28px;border-radius:50%;display:grid;place-items:center;font-weight:800;font-size:.85em;background:var(--pn2);border:2px solid var(--ln);color:var(--mu);z-index:1}
.fx-i.ok .fx-n{background:var(--acc);border-color:var(--acc);color:#fff}
.fx-i.nx .fx-n{border-color:var(--y);color:var(--y);box-shadow:0 0 0 4px #fff20022;animation:blink 1.6s infinite}
.fx-t{font-weight:700;padding-top:4px}.fx-t em{font-style:normal;font-size:.72em;background:#fff20022;color:#e6d400;border-radius:10px;padding:1px 7px;margin-left:4px}
.fx-i:not(.ok) .fx-t{color:var(--mu)}
.fx-d{font-size:.84em;color:var(--mu)}
.sn{font-size:.85em;font-weight:700;border-radius:10px;padding:0 7px;margin-left:4px;background:var(--pn2)}.sn-L{color:#22c55e}.sn-A{color:#FACC15}.sn-P{color:#ff3b55}
/* settings */
.cfg{width:min(560px,96vw)}
.tabs{display:flex;gap:4px;padding:0 20px;border-bottom:1px solid var(--ln);overflow-x:auto}
.tabs button{border:0;background:none;padding:10px 10px;color:var(--mu);cursor:pointer;border-bottom:2px solid transparent;font-weight:600;white-space:nowrap}
.tabs button.on{color:var(--tx);border-color:var(--acc)}
.row{display:flex;align-items:center;gap:10px;margin:10px 0}
.row>label:first-child{flex:0 0 170px;color:var(--mu)}
.row input[type=text],.row input[type=number],.row select{flex:1;height:34px;border-radius:8px;border:1px solid var(--ln);background:var(--pn2);padding:0 10px;min-width:0}
.sw{display:flex;gap:6px;flex-wrap:wrap}
.sw button{width:26px;height:26px;border-radius:50%;border:2px solid var(--pn);cursor:pointer;box-shadow:0 0 0 1px var(--ln)}
.sw button.on{box-shadow:0 0 0 2px var(--tx)}
.seg{display:flex;border:1px solid var(--ln);border-radius:8px;overflow:hidden}
.seg button{border:0;background:var(--pn2);padding:6px 12px;cursor:pointer;color:var(--mu)}
.seg button.on{background:var(--acc);color:#fff}
.sl{display:flex;flex-direction:column;gap:6px}
.si{display:flex;align-items:center;gap:8px;background:var(--pn2);border:1px solid var(--ln);border-radius:9px;padding:6px 8px}
.si.drag{opacity:.4}
.si .hd{cursor:grab;color:var(--mu)}
.si input[type=text]{flex:1;height:28px;border-radius:6px;border:1px solid var(--ln);background:var(--pn);padding:0 8px;min-width:0}
.si input[type=color]{width:30px;height:28px;border:0;background:none;padding:0;cursor:pointer}
.si code{font-size:.78em;color:var(--mu);min-width:28px}
.si .tg{font-size:.82em}
.hint{color:var(--mu);font-size:.85em;background:var(--pn2);border:1px dashed var(--ln);border-radius:8px;padding:8px 10px;margin:8px 0}
.map{display:grid;grid-template-columns:150px 1fr;gap:6px 10px;align-items:center}
.map select{height:30px;border-radius:7px;border:1px solid var(--ln);background:var(--pn2);padding:0 6px;min-width:0}
.map label{color:var(--mu);font-size:.9em}
.map .req:after{content:" *";color:#ef4444}
.res{max-height:180px;overflow:auto;border:1px solid var(--ln);border-radius:8px;margin:6px 0}
.res div{padding:6px 10px;cursor:pointer;border-bottom:1px solid var(--ln);font-size:.9em}
.res div:hover,.res div.on{background:var(--acc2)}
.res b{font-family:Consolas,monospace}
.df{padding:12px 20px;border-top:1px solid var(--ln);display:flex;gap:8px;justify-content:flex-end}
.toast{position:fixed;bottom:18px;left:50%;transform:translateX(-50%) translateY(80px);background:var(--tx);color:var(--bg);padding:9px 16px;border-radius:10px;font-weight:600;transition:transform .25s;z-index:99}
.toast.on{transform:translateX(-50%)}
.load{position:fixed;top:0;left:0;height:3px;background:var(--acc);z-index:99;transition:width .3s;width:0}
.demo-b{background:#fff2001a;color:#e6d400;border:1px solid #fff20055;border-radius:20px;padding:3px 10px;font-size:.78em;font-weight:700;white-space:nowrap;cursor:pointer}
.views.pf{margin-left:6px}.views.pf button{padding:6px 10px}
html[data-pf=operador] .card .pa{font-size:1em}html[data-pf=operador] .op{font-size:1.12em}html[data-pf=operador] .kpi .v{font-size:1.9em}html.tv{--fs:1.15}
::-webkit-scrollbar{width:9px;height:9px}::-webkit-scrollbar-thumb{background:var(--ln);border-radius:9px}::-webkit-scrollbar-track{background:transparent}
@media(max-width:900px){.pnl{grid-template-columns:1fr}.sub,.live .lbl{display:none}}
/* ===== s&#243;brio: sem efeitos decorativos ===== */
*,*:before,*:after{animation:none!important}
.cy-bar i{animation:cyc linear forwards!important}
.top{padding:8px 16px;gap:10px;border-bottom:1px solid var(--ln);border-top:3px solid var(--acc)}
.top:after{display:none}
.tbf{display:flex;gap:8px;align-items:center;flex:1 1 auto;min-width:0}
.tbf .srch{flex:0 1 340px}
.fbar{padding:8px 16px;gap:6px}
.views{margin-left:0;padding:2px;border-radius:8px}
.views button{padding:5px 11px;border-radius:6px}
.views button.on{box-shadow:none}
.ib{border-radius:8px;height:32px;min-width:32px}
.sel,.srch input{height:32px;border-radius:8px}
.srch svg{top:8px}
.chip{border-radius:6px;padding:4px 9px;color:var(--tx);background:var(--pn)}
.chip i{background:var(--sc)!important}
.chip.on{background:var(--sc);border-color:var(--sc);color:#fff!important}
.chip.on i{background:#fff!important}.chip.on b{color:#fff}
.ib.cyc{border-radius:6px;height:28px;font-weight:600}
/* KPIs: faixa &#250;nica */
.kpis{display:flex;gap:0;margin:10px 16px 0;padding:0;background:var(--pn);border:1px solid var(--ln);border-radius:10px;overflow:hidden}
.kpi{flex:1 1 0;border:0;border-radius:0;border-right:1px solid var(--ln);padding:8px 14px;background:none!important;box-shadow:none!important;min-width:0}
.kpi:last-child{border-right:0}
.kpi:before,.kpi:after{display:none}
.kpi .l{text-transform:none;letter-spacing:0;font-size:.8em;font-weight:500}
.kpi .v{font-size:1.4em;font-weight:700}
.kpi .s{font-size:.75em}
.kpi.ck:hover{background:var(--pn2)!important}
.kpi[data-k=late] .v{color:#b07d00}.kpi[data-k=crit] .v{color:#c4001d}
html[data-theme=dark] .kpi[data-k=late] .v{color:#facc15}html[data-theme=dark] .kpi[data-k=crit] .v{color:#ff5468}
.main{padding:10px 16px 12px}
/* colunas */
.col,html[data-theme=light] .col{background:var(--bg2);border-color:var(--ln)}
html[data-theme=light] .col{background:#f1eeea}
.ch,html[data-theme=light] .ch{background:none;padding:9px 10px;border-bottom:1px solid var(--ln)}
.ch .bar{width:8px;height:8px;border-radius:50%}
.ch .cn{text-transform:none;letter-spacing:0;font-size:.88em}
.ch .ct{border:0;background:none;color:var(--mu);padding:0;font-weight:600}
.cb{gap:6px;padding:6px}
.cb>.cm{padding:0 4px!important}
/* cart&#245;es */
.card{border-left:1px solid var(--ln);border-radius:8px;padding:9px 10px;box-shadow:none!important;transition:border-color .1s}
.card:hover{transform:none;border-color:var(--acc)}
.pa{font-weight:500;margin:4px 0 3px}
.pa small{font-weight:400}
.meta{display:block;font-size:.78em;line-height:1.5}.meta span{display:inline}
.meta span:not(:last-child):after{content:"\00b7";margin:0 6px;color:var(--ln)}
.age{border-radius:4px;font-weight:600;background:none!important;padding:0}
.age.c:before{display:none}
.obs,html[data-theme=light] .obs{background:none;padding:4px 0 0;border-top:1px dashed var(--ln);border-radius:0;margin-top:6px}
.mf{gap:8px;margin-top:6px}
.mf .mf-b{flex:0 0 48px;height:4px;background:var(--ln);border-radius:2px;overflow:hidden}
.mf .mf-b i{display:block;height:100%;background:#7A726A}
.mf span:last-child{margin:0;font-size:.74em}
/* status */
.st{border-radius:4px;padding:1px 7px;font-weight:600}
/* painel */
.stn{border-top:1px solid var(--ln);border-left:3px solid var(--sc);border-radius:8px}
.stn .lamp{display:none}
.stn .lamp.alr{display:block;background:#c4001d;width:8px;height:8px;box-shadow:none!important}
.stn .nm{text-transform:none;letter-spacing:0;font-size:.85em}
.stn .n{font-size:2em;font-weight:700}
.pipe:before{background:none!important;height:0}
.pipe:after{content:"\203A";font-size:1.6em;color:var(--mu)}
.pipe{flex:0 0 22px}
.box h4,.sec,.l2,.fx-r .l,.fd .l,.fo-l,.fo-k span,.g th{text-transform:none!important;letter-spacing:0!important}
.box h4{font-size:.9em;color:var(--tx);font-weight:600}
.box{border-radius:10px}
.alr-i{border-left-width:3px}
/* foco */
.fo-h{border-left-width:1px;border-radius:10px;padding:10px 16px}
.fo-dot{box-shadow:none;width:10px;height:10px}
.fo-t{font-size:1.4em;font-weight:700}
.fo-k b{font-size:1.25em;font-weight:700}
.fo-nx i{width:8px;height:8px}.fo-nx i.on{width:20px}
/* detalhe */
.fx-i.nx .fx-n{box-shadow:none}
.fx-n{border-width:1px}
.fx-t{font-weight:600}
.pb i{background:var(--acc)}
.fx-w{border-radius:8px}
.dr{box-shadow:-8px 0 24px #0000001a}
.ov{backdrop-filter:none}
.tl div.ok:before{box-shadow:none}
.g th{font-size:.8em;font-weight:600}
/* situa&#231;&#227;o por cor */
.kpis{flex-wrap:wrap}
.kpi{border-top:3px solid var(--kc)}
.kpi .l{display:flex;align-items:center;gap:6px}
.kpi .kd{width:8px;height:8px;border-radius:50%;background:var(--kc);flex:none}
.kpi[data-k=late] .v,html[data-theme=dark] .kpi[data-k=late] .v{color:#A77A00}
.kpi[data-k=crit] .v,html[data-theme=dark] .kpi[data-k=crit] .v{color:#C4001D}
.kpi[data-k=done] .v{color:#15803D}
.kpi[data-k=open] .v{color:#D96A12}
.leg{flex:0 0 100%;display:flex;gap:16px;padding:6px 14px;border-top:1px solid var(--ln);font-size:.75em;color:var(--mu);background:var(--pn2)}
.leg span{display:flex;align-items:center;gap:6px}.leg i{width:8px;height:8px;border-radius:50%}
.card{border-left:3px solid var(--kc)!important}
.age.w{color:#A77A00!important}.age.c{color:#C4001D!important}
.brand{padding-right:12px;margin-right:2px;border-right:1px solid var(--ln)}.brand .logo{height:36px;max-width:170px}
/* respons&#225;vel / obra */
.ro{display:grid;grid-template-columns:1fr 1fr;gap:4px 10px;margin:6px 0 4px;padding:6px 8px;background:var(--pn2);border-radius:6px}
.ro div{min-width:0}.ro small{display:block;font-size:.7em;color:var(--mu)}
.ro b{display:block;font-size:.85em;font-weight:600;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.ro .nd{color:var(--mu);font-weight:400;font-style:italic}
/* tela cheia (painel dos colaboradores) */
html.tv{--fs:1.18}
html.tv .fbar,html.tv .top .views,html.tv .top .tbf,html.tv #bRef,html.tv #bCfg,html.tv #upd{display:none!important}
html.tv .top{padding:6px 16px}
html.tv .clock{font-size:1.5em}
html.tv .fo-g{grid-template-columns:repeat(auto-fill,minmax(380px,1fr))}
html.tv .fo-t{font-size:1.8em}
html.tv .card .op{font-size:1.2em}
html.tv .ro b{font-size:1em}
/* tempo por processo */
.gt{display:flex;gap:2px;border-radius:8px;overflow:hidden;margin:2px 0 6px}
.gt-s{min-width:64px;padding:6px 8px;background:#e7e1d8;color:var(--tx);overflow:hidden}
html[data-theme=dark] .gt-s{background:#2a2e37}
.gt-s b{display:block;font-size:.9em}.gt-s span{display:block;font-size:.72em;color:var(--mu);white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.gt-s.wait{background:#fde7d3}.gt-s.wait.w{background:#fdf0b5}.gt-s.wait.c{background:#fbd0d6}
html[data-theme=dark] .gt-s.wait{background:#5a3412}
.fx-du{margin-left:8px;font-size:.75em;font-weight:600;color:var(--mu);background:var(--pn2);border:1px solid var(--ln);border-radius:4px;padding:0 6px}
.mf>span:nth-child(2){flex:1;min-width:0;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}.mf-w{flex:none;font-size:.74em!important;color:var(--tx)}
.syn{display:flex;align-items:center;gap:7px;padding-right:12px;border-right:1px solid var(--ln);margin-right:2px}
.syn-m{width:26px;height:26px;display:block}
.syn-t{font-size:1.15em;letter-spacing:-.02em;line-height:1}.syn-t b{font-weight:800;color:var(--tx)}.syn-t i{font-style:normal;font-weight:500;color:var(--acc)}
html.tv .syn-m{width:32px;height:32px}html.tv .syn-t{font-size:1.35em}
.ro-pz{order:3;grid-column:1/-1}.ro .pz b{display:inline;font-size:1em}.pz.c{color:inherit}
.pz{font-size:.85em;font-weight:500;white-space:nowrap}.pz b{font-weight:700}.pz small{color:var(--mu);font-weight:400}
.pz.w b{color:#A77A00}.pz.c b,.pz.c{color:#C4001D}.pz.ok{color:#15803D;font-weight:600}
.fd .v .pz{font-size:1em}
html.tv .pz{font-size:1em}
/* ===== Andamento ===== */
.an{flex:1;min-height:0;display:flex;flex-direction:column;gap:8px}
.an-bar{display:flex;align-items:center;gap:12px;font-size:.9em}
.an-bar span{color:var(--mu)}.an-bar label{color:var(--mu);font-size:.9em}
.an-h,.an-r{display:grid;grid-template-columns:minmax(220px,1.3fr) minmax(150px,.8fr) minmax(420px,3fr) 130px;gap:16px;align-items:center}
.an-h{padding:0 16px 0 19px;font-size:.75em;color:var(--mu);font-weight:600}
.an-l{flex:1;min-height:0;overflow:auto;display:flex;flex-direction:column;gap:6px;padding-bottom:6px}
.an-r{background:var(--pn);border:1px solid var(--ln);border-left:3px solid var(--kc);border-radius:10px;padding:10px 16px;cursor:pointer;transition:border-color .1s}
.an-r:hover{border-color:var(--acc);border-left-color:var(--kc)}
.an-c1,.an-c2{min-width:0}
.an-c1 .op{font-size:1.05em}
.an-p{font-size:.85em;font-weight:500;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.an-m{font-size:.78em;color:var(--mu);white-space:nowrap;overflow:hidden;text-overflow:ellipsis;margin-top:2px}
.an-m .nd{font-style:italic}
.an-c2 .an-m{color:var(--tx);font-weight:500;margin-top:5px}
.an-c4{text-align:right;line-height:1.35}.an-c4 b.pz{font-size:.95em}.an-c4 div.pz{font-size:.78em}
.an-c4 .pz.c{color:#C4001D}.an-c4 .pz.w{color:#A77A00}
/* pipeline */
.pp{display:flex;align-items:flex-start;min-width:0}
.pn{flex:none;display:flex;flex-direction:column;align-items:center;width:64px;text-align:center}
.pn b{width:16px;height:16px;border-radius:50%;border:2px solid #d6cfc5;background:var(--pn);display:block;box-sizing:border-box}
.pn.ok b{background:#2b2825;border-color:#2b2825;position:relative}
.pn.ok b:after{content:"";position:absolute;left:4px;top:1px;width:4px;height:7px;border:solid #fff;border-width:0 2px 2px 0;transform:rotate(45deg)}
.fin .pn.ok b{background:#16A34A;border-color:#16A34A}
.pn.nx b{border-width:4px;border-color:#F57F26}
.pn.nx.w b{border-color:#E6B800}.pn.nx.c b{border-color:#C4001D}
.pn small{font-size:.72em;color:var(--mu);margin-top:4px;white-space:nowrap}
.pn.ok small,.pn.nx small{color:var(--tx);font-weight:600}
.pn u{text-decoration:none;font-size:.7em;color:var(--mu);white-space:nowrap;min-height:1.2em}
.pn.nx u{font-weight:700;color:#D96A12}.pn.nx.w u{color:#A77A00}.pn.nx.c u{color:#C4001D}
.pc{flex:1 1 0;min-width:10px;height:2px;background:#e7e1d8;margin:7px -24px 0;position:relative}
.pc.ok{background:#2b2825}.fin .pc.ok{background:#16A34A}.cx .pn.ok b,.cx .pc.ok{background:#A39A90;border-color:#A39A90}
.pc em{position:absolute;left:50%;top:-15px;transform:translateX(-50%);font-style:normal;font-size:.66em;color:var(--mu);background:var(--pn);padding:0 3px;white-space:nowrap}
html[data-theme=dark] .pn b{border-color:#57514b}html[data-theme=dark] .pc{background:#2b2825}
html[data-theme=dark] .pn.ok b,html[data-theme=dark] .pc.ok{background:#a39a90;border-color:#a39a90}
/* pipeline compacto (cart&#227;o) */
.pp.sm{flex:none}.pp.sm .pn{width:12px}.pp.sm .pn b{width:10px;height:10px;border-width:1.5px}
.pp.sm .pn.ok b:after{display:none}.pp.sm .pn.nx b{border-width:3px}
.pp.sm .pc{flex:0 0 8px;min-width:8px;margin:4px -2px 0;height:2px}
.mf{display:flex;align-items:center;gap:8px;margin-top:7px}
.mf>span{flex:1;min-width:0;font-size:.74em;color:var(--mu);white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
/* refinamentos gerais */
.card .r1 .op{font-size:1.02em}
.ro{background:var(--bg)}
html.tv .an-r{padding:12px 18px}html.tv .pn{width:76px}
@media(max-width:1250px){.an-h,.an-r{grid-template-columns:minmax(180px,1.2fr) minmax(120px,.7fr) minmax(360px,3fr) 110px;gap:10px}.pn{width:54px}}
.pzb{font-style:normal;font-size:.82em;font-weight:600;padding:1px 6px;border-radius:4px;background:var(--pn2);color:var(--mu);white-space:nowrap}
.pz.w .pzb{background:#fdf0b5;color:#7a5900}.pz.c .pzb{background:#fde2e6;color:#b0001a}
.pz.c,.pz.w{color:var(--tx)!important}.pz b{font-weight:600}
.an-c4 .pzb{display:inline-block;margin-top:3px}
/* ===== modo colaborador ===== */
html.cm .fbar,html.cm .kpis,html.cm .top .views,html.cm .top .tbf,html.cm #upd,html.cm #bTv,html.cm #bRef{display:none!important}
html.cm .main{padding:20px 28px;overflow:auto}
.ib.cmb{font-weight:600}
html.cm .ib.cmb{background:var(--pn2)}
.ch-w{max-width:1300px;margin:0 auto;width:100%}
.ch-hd{display:flex;align-items:flex-end;gap:20px;margin:10px 0 22px}
.ch-hd h1{margin:0;font-size:1.9em;font-weight:700}.ch-hd p{margin:4px 0 0;color:var(--mu);font-size:1.05em}
.ch-s{margin-left:auto;flex:0 0 280px}
.ch-g{display:grid;grid-template-columns:repeat(auto-fill,minmax(220px,1fr));gap:14px}
.ch-t{display:flex;flex-direction:column;align-items:center;gap:8px;padding:22px 14px 18px;background:var(--pn);border:1px solid var(--ln);border-radius:14px;cursor:pointer;font:inherit;color:inherit;transition:border-color .12s,transform .12s}
.ch-t:hover,.ch-t:focus-visible{border-color:var(--acc);outline:none;transform:translateY(-2px)}
.av{width:64px;height:64px;border-radius:50%;display:grid;place-items:center;background:#fdebdc;color:#b2540c;font-weight:800;font-size:1.4em;letter-spacing:.02em}
.av.lg{width:56px;height:56px;font-size:1.25em}
.ch-n{font-weight:700;font-size:1.08em;text-align:center}
.ch-c{color:var(--mu);font-size:.9em}.ch-c b{color:var(--tx)}
.ch-l{font-size:.8em;font-weight:700;color:#b0001a;background:#fde2e6;border-radius:20px;padding:2px 10px}
.ch-ok{font-size:.8em;font-weight:600;color:#15803D;background:#dcfce7;border-radius:20px;padding:2px 10px}
.cu{max-width:1400px;margin:0 auto;width:100%}
.cu-hd{display:flex;align-items:center;gap:16px;margin-bottom:18px}
.cu-hd h1{margin:0;font-size:1.7em}.cu-hd p{margin:2px 0 0;color:var(--mu)}.vlate{color:#b0001a}
.cu-c{display:grid;grid-template-columns:1fr 1fr;gap:22px;align-items:start}
.cu-c h2{font-size:1.05em;margin:0 0 10px;display:flex;align-items:center;gap:8px}.cu-c h2 span{background:var(--pn);border:1px solid var(--ln);border-radius:20px;padding:0 10px;font-size:.85em;color:var(--mu)}
.ct{background:var(--pn);border:1px solid var(--ln);border-left:4px solid var(--kc);border-radius:12px;padding:14px 16px;margin-bottom:10px;cursor:pointer}
.ct:hover{border-color:var(--acc);border-left-color:var(--kc)}
.ct-h{display:flex;align-items:center;gap:10px;flex-wrap:wrap}
.ct-tag{font-size:.72em;font-weight:800;background:#1F1F22;color:#fff;border-radius:5px;padding:2px 7px;letter-spacing:.04em}.ct-tag.os{background:#2563EB}
.ct-num{font-size:1.35em}
.ct-p{font-size:1.08em;font-weight:600;margin:8px 0 4px}
.ct-m{display:flex;flex-wrap:wrap;gap:4px 18px;color:var(--mu);font-size:.9em}.ct-m b{color:var(--tx);font-weight:600}
.ct-f{margin-top:4px;padding-top:16px;overflow-x:auto}
.ct-nx{margin-top:8px;font-size:.92em;color:var(--mu)}.ct-nx b{color:var(--tx)}
.ct .pz{font-size:.95em}
@media(max-width:1000px){.cu-c{grid-template-columns:1fr}}
/* ===== splash ===== */
.splash{position:fixed;inset:0;z-index:200;background:#fff;display:grid;place-items:center;transition:opacity .45s;cursor:pointer}
html[data-theme=dark] .splash{background:#0c0d10}
.splash.out{opacity:0;pointer-events:none}
.sp-in{display:flex;flex-direction:column;align-items:center}
.sp-m{width:96px;height:96px;overflow:visible}
.splash .sp-bg{transform-origin:24px 24px;animation:spPop .5s cubic-bezier(.2,.9,.3,1.2) both!important}
.splash .sp-s{stroke-dasharray:70;stroke-dashoffset:70;animation:spDraw .8s .35s ease-out forwards!important}
.splash .sp-d1,.splash .sp-d2{transform-box:fill-box;transform-origin:center;transform:scale(0);animation:spDot .3s ease-out forwards!important}
.splash .sp-d2{animation-delay:.45s!important}.splash .sp-d1{animation-delay:1.05s!important}
.sp-w{margin-top:18px;font-size:2.6em;letter-spacing:-.03em;line-height:1;opacity:0;animation:spUp .5s 1s ease-out forwards!important}
.sp-w b{font-weight:800;color:#1F1F22}.sp-w i{font-style:normal;font-weight:500;color:#F57F26}
html[data-theme=dark] .sp-w b{color:#fff}
.sp-sub{margin-top:6px;color:#76716b;font-size:1em;opacity:0;animation:spUp .5s 1.2s ease-out forwards!important}
.sp-ln{margin-top:22px;width:160px;height:3px;border-radius:3px;background:#ece6de;overflow:hidden}
.sp-ln i{display:block;height:100%;width:0;background:#F57F26;animation:spBar 1.9s .2s ease-in-out forwards!important}
@keyframes spPop{from{transform:scale(.4);opacity:0}to{transform:scale(1);opacity:1}}
@keyframes spDraw{to{stroke-dashoffset:0}}
@keyframes spDot{to{transform:scale(1)}}
@keyframes spUp{from{opacity:0;transform:translateY(8px)}to{opacity:1;transform:none}}
@keyframes spBar{to{width:100%}}
@media(prefers-reduced-motion:reduce){.splash *{animation:none!important;opacity:1!important;stroke-dashoffset:0!important;transform:none!important}}
/* ===== tela inicial ===== */
.ch-w{max-width:1500px}
.ch-bar{display:flex;align-items:center;gap:20px;margin:4px 0 18px;flex-wrap:wrap}
.ch-s{flex:0 1 360px;margin:0}.ch-s input{height:42px;font-size:1.02em;border-radius:10px;padding-left:38px}.ch-s svg{top:13px;left:13px}
.ch-sum{margin-left:auto;display:flex;gap:18px;color:var(--mu);font-size:.92em;flex-wrap:wrap}
.ch-sum b{color:var(--tx)}.ch-sum-l b{color:#b0001a}
.ch-g{grid-template-columns:repeat(auto-fill,minmax(300px,1fr));gap:12px}
.ch-t{flex-direction:row;align-items:center;gap:14px;padding:16px 18px;text-align:left;border-left:4px solid var(--kc);border-radius:12px}
.ch-t:hover,.ch-t:focus-visible{transform:none;border-left-color:var(--kc)}
.ch-t .av{width:54px;height:54px;font-size:1.2em;flex:none}
.ch-i{flex:1;min-width:0;display:flex;flex-direction:column;gap:3px}
.ch-n{text-align:left;font-size:1.08em;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.ch-c{display:flex;align-items:center;gap:6px}.ch-c i{width:3px;height:3px;border-radius:50%;background:var(--mu)}
.ch-pb{height:4px;border-radius:3px;background:var(--ln);overflow:hidden;margin-top:4px;max-width:180px}.ch-pb i{display:block;height:100%;background:#C4001D}
.ch-l,.ch-ok{flex:none;display:flex;flex-direction:column;align-items:center;justify-content:center;min-width:64px;padding:6px 8px;border-radius:10px;line-height:1.1;font-size:.75em}
.ch-l b{font-size:1.6em;font-weight:800}
.ch-ok{padding:10px 8px}
html.tv .ch-g{grid-template-columns:repeat(auto-fill,minmax(340px,1fr))}
/* ===== atribui&#231;&#227;o ===== */
.an-h,.an-r{grid-template-columns:22px minmax(220px,1.3fr) minmax(150px,.8fr) minmax(400px,3fr) 120px}
@media(max-width:1250px){.an-h,.an-r{grid-template-columns:22px minmax(170px,1.2fr) minmax(120px,.7fr) minmax(340px,3fr) 105px}}
.an-ck{display:flex;align-items:center;justify-content:center;height:100%;cursor:pointer}
.an-ck input,.an-all{width:16px;height:16px;accent-color:var(--acc);cursor:pointer}
.an-r.sel{background:#fff8f1;border-color:#f6c79e}
html.cm .an-ck,html.tv .an-ck,html.tv .an-h>span:first-child{visibility:hidden}
.an-bulk{display:flex;align-items:center;gap:10px;background:#1F1F22;color:#fff;border-radius:10px;padding:8px 12px;font-size:.92em}
.an-bulk span{opacity:.75}.an-bulk select{height:32px;border-radius:8px;border:0;padding:0 8px;min-width:200px;color:#1F1F22}
.an-bulk .ib:not(.pri){background:transparent;color:#fff;border-color:#ffffff40}
.asg{display:flex;align-items:center;gap:10px;background:var(--pn2);border:1px solid var(--ln);border-radius:10px;padding:10px 12px;margin-bottom:6px}
.asg .l{font-size:.72em;color:var(--mu)}.asg b{font-size:1.05em}.asg .nd{color:var(--mu);font-weight:400}
.asg select{height:34px;border-radius:8px;border:1px solid var(--ln);background:var(--pn);padding:0 8px;min-width:220px}
.an-r{flex:none}
html[data-theme=light] .ib.pri:hover,.ib.pri:hover{background:#e06f18;border-color:#e06f18;color:#fff}
/* ===== inspirado no Produttivo ===== */
.an-av,.an-fx{display:flex;align-items:center;gap:10px;background:var(--pn);border:1px solid #f3d27a;border-radius:10px;padding:9px 14px;font-size:.92em}
.an-av svg{color:#c48a00}.an-av .ib,.an-fx .ib{margin-left:auto}
.an-fx{border-color:var(--ln)}
.pl{display:grid;grid-template-columns:1fr 1fr;gap:10px}
.pl-c{background:var(--pn2);border:1px solid var(--ln);border-radius:10px;padding:10px 12px;display:grid;grid-template-columns:1fr 1fr;gap:6px 12px}
.pl-h{grid-column:1/-1;font-weight:700;font-size:.85em}
.pl small,.w4 small{display:block;font-size:.72em;color:var(--mu)}.pl b,.w4 b{display:block;font-size:.95em}.pl em,.w4 em{display:block;font-style:normal;font-size:.74em;color:var(--mu)}
.pl .nd,.w4 .nd{color:var(--mu);font-weight:400}
.pl-atr{display:flex;gap:8px;align-items:flex-start;margin-top:8px;background:#fde2e6;color:#7a0012;border-radius:8px;padding:8px 12px;font-size:.88em}
.w4{display:grid;grid-template-columns:repeat(4,1fr);gap:8px;margin-top:10px}
.w4>div{background:var(--pn);border:1px solid var(--ln);border-radius:10px;padding:8px 10px;min-width:0}.w4 b{white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
/* calend&#225;rio */
.cl{flex:1;min-height:0;display:flex;flex-direction:column;gap:10px}
.cl-bar{display:flex;align-items:center;gap:6px}.cl-bar h3{margin:0 0 0 10px;font-size:1.2em}.cl-lg{color:var(--mu);font-size:.85em}
.cl-g{flex:1;min-height:0;display:grid;grid-template-columns:repeat(7,1fr);grid-template-rows:auto repeat(6,1fr);background:var(--ln);gap:1px;border:1px solid var(--ln);border-radius:10px;overflow:hidden}
.cl-h{background:var(--pn2);text-align:center;font-size:.8em;font-weight:600;padding:6px;color:var(--mu)}
.cl-d{background:var(--pn);padding:4px 6px;min-height:70px;overflow:hidden;display:flex;flex-direction:column;gap:2px}
.cl-d.out{background:var(--bg)}.cl-d.out .cl-n{opacity:.4}
.cl-n{font-size:.78em;font-weight:600;color:var(--mu);align-self:flex-end}
.cl-d.hj .cl-n{background:var(--acc);color:#fff;border-radius:10px;padding:0 7px}
.cl-e{font-size:.74em;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;border-left:3px solid var(--kc);background:var(--pn2);border-radius:3px;padding:1px 5px;cursor:pointer}
.cl-e:hover{background:#fff1e4}.cl-more{font-size:.72em;color:var(--mu)}
/* equipe no painel */
.eq{display:flex;flex-direction:column;gap:8px}
.eq-r{display:grid;grid-template-columns:34px minmax(140px,1fr) 3fr 120px 90px;gap:10px;align-items:center;font-size:.88em}
.av.sm{width:30px;height:30px;font-size:.75em}
.eq-n{font-weight:600;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.eq-b{display:flex;height:10px;border-radius:6px;background:var(--pn2);overflow:hidden}.eq-b .o{background:#F57F26}.eq-b .s{background:#2563EB}
.eq-v{color:var(--mu);text-align:right}.eq-l{text-align:right;color:#15803D;font-weight:600}.eq-l b{color:#C4001D}
/* colaborador: abas */
.cu-k{display:grid;grid-template-columns:repeat(4,1fr);gap:10px;margin-bottom:16px}
.cu-t{display:flex;flex-direction:column;align-items:flex-start;gap:2px;background:var(--pn);border:1px solid var(--ln);border-top:4px solid #A39A90;border-radius:12px;padding:12px 16px;cursor:pointer;font:inherit;color:inherit;text-align:left}
.cu-t b{font-size:1.9em;line-height:1}.cu-t span{color:var(--mu);font-size:.92em}
.cu-t.atr{border-top-color:#DD0021}.cu-t.atr b{color:#C4001D}.cu-t.hoje{border-top-color:#E6B800}.cu-t.hoje b{color:#A77A00}.cu-t.prox{border-top-color:#F57F26}
.cu-t.on{border-color:var(--tx);box-shadow:0 0 0 1px var(--tx)}
.cu-l{display:grid;grid-template-columns:repeat(auto-fill,minmax(520px,1fr));gap:12px}.cu-l .ct{margin:0}
@media(max-width:1100px){.cu-l{grid-template-columns:1fr}.w4{grid-template-columns:1fr 1fr}}
.tbf .srch{flex:1 1 200px}
@media(max-width:1750px){#upd{display:none}}
/* ===== marcas no topo ===== */
.brand{padding-right:14px;border-right:1px solid var(--ln)}.brand .logo{height:40px;max-width:190px;image-rendering:auto}
.syn{border-right:1px solid var(--ln);padding:0 14px 0 2px;margin-right:4px}
.syn-m{width:28px;height:28px}.syn-t{font-size:1.2em}
.av.xs{width:22px;height:22px;font-size:.62em}
/* ===== tela inicial: s&#243; nomes ===== */
.ch-w{max-width:1400px}
.ch-bar{justify-content:center;margin:6px 0 22px}.ch-s{flex:0 1 460px}
.ch-sec{margin-bottom:26px}
.ch-sec h2{font-size:.95em;font-weight:700;color:var(--mu);margin:0 0 10px;display:flex;align-items:center;gap:8px;text-transform:none}
.ch-sec h2 span{font-size:.85em;background:var(--pn);border:1px solid var(--ln);border-radius:20px;padding:0 9px;font-weight:600}
.ch-g{grid-template-columns:repeat(auto-fill,minmax(210px,1fr));gap:10px}
.ch-t{flex-direction:column;align-items:center;justify-content:center;gap:10px;padding:18px 10px 16px;border:1px solid var(--ln);border-left:1px solid var(--ln);border-radius:14px;text-align:center;min-height:128px}
.ch-t:hover,.ch-t:focus-visible{border-color:var(--acc);border-left-color:var(--acc);box-shadow:0 4px 14px #f57f2622}
.ch-t .av{width:56px;height:56px;font-size:1.15em}
.ch-t .ch-n{font-size:.98em;font-weight:700;white-space:normal;text-align:center;line-height:1.25}
.ch-g.gs .ch-t{background:#1F1F22;border-color:#1F1F22;color:#fff}
.ch-g.gs .ch-t:hover{border-color:var(--acc);box-shadow:0 0 0 2px var(--acc)}
html.tv .ch-g{grid-template-columns:repeat(auto-fill,minmax(230px,1fr))}
.syn{border-right:1px solid var(--ln);padding:0 16px 0 0;margin-right:4px}.syn-m{width:32px;height:32px}.syn-t{font-size:1.3em}
.brand{border-right:none;border-left:1px solid var(--ln);padding:0 4px 0 14px;margin-left:4px}.brand .logo{height:38px}
.live{border-left:1px solid var(--ln);padding-left:12px}
/* ===== login ===== */
.lg-ov{position:fixed;inset:0;z-index:120;background:#1f1f2299;display:grid;place-items:center;backdrop-filter:blur(2px)}
.lg{width:min(380px,92vw);background:var(--pn);border-radius:16px;padding:26px 26px 20px;display:flex;flex-direction:column;align-items:center;gap:6px;box-shadow:0 20px 60px #0004}
.lg h3{margin:8px 0 0;font-size:1.25em}.lg p{margin:0 0 10px;color:var(--mu);font-size:.9em}
.lg label{width:100%;font-size:.8em;color:var(--mu);font-weight:600;display:flex;flex-direction:column;gap:4px;margin-top:6px}
.lg input{height:42px;border-radius:10px;border:1px solid var(--ln);background:var(--pn2);padding:0 12px;font-size:1.05em;color:var(--tx);outline:none}
.lg input:focus{border-color:var(--acc);box-shadow:0 0 0 3px #f57f2633}
.lg-e{min-height:1.2em;color:#C4001D;font-size:.85em;font-weight:600;margin-top:6px}
.lg-b{display:flex;gap:8px;width:100%;margin-top:4px}.lg-b .ib{flex:1;height:42px;font-size:1em}
.lg-d{margin-top:12px;font-size:.8em;color:var(--mu);text-align:center}
/* ===== polish: sistema de raios (badge 6 &#183; controle 8 &#183; cart&#227;o 12 &#183; janela 16) ===== */
.st,.age,.pzb,.sn,.ct-tag,.chip,.fx-du,.ch-sec h2 span{border-radius:6px}
.ib,.sel,.srch input,.views,.seg,.lg input,.asg select,.an-bulk select,.row input[type=text],.row input[type=number],.row select,.si,.si input[type=text]{border-radius:8px}
.views button,.seg button{border-radius:6px}
.card,.an-r,.box,.kpis,.col,.ct,.ch-t,.fo-h,.cl-g,.pl-c,.w4>div,.asg,.an-av,.an-fx,.an-bulk,.cu-t,.fx-r,.fd,.stn,.alr-i,.gw,.hint,.fx-w,.pl-atr,.res{border-radius:12px}
.lg,.dr .dh{border-radius:16px}.dr .dh{border-radius:0}
.ch-sec h2 span,.cu-c h2 span{border-radius:999px}
/* r&#243;tulos por extenso: pipeline com duas linhas */
.pn{width:92px}.pn small{white-space:normal;line-height:1.15;max-width:88px}
.pc{margin:7px -36px 0}
.mf-w{max-width:62%;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
.an-c1 .op{font-size:.98em}
.ct-tag{font-size:.7em;letter-spacing:.02em}
/* tipografia: n&#250;meros tabulares e hierarquia */
.kpi .v,.fo-k b,.cu-t b,.op,.ct-num{font-variant-numeric:tabular-nums;letter-spacing:-.01em}
.kpi .l{color:var(--mu)}
/* foco vis&#237;vel */
.ib:focus-visible,.chip:focus-visible,.ch-t:focus-visible,.an-r:focus-visible,.cu-t:focus-visible,.views button:focus-visible{outline:2px solid var(--acc);outline-offset:2px}
/* ===== responsivo ===== */
@media(max-width:820px){
 body{overflow:auto}.app{height:auto;min-height:100vh}
 .top{flex-wrap:wrap;gap:8px;padding:8px 12px}
 .top .views{order:5;width:100%;overflow-x:auto}.top .tbf{order:6;width:100%}
 .syn-t{display:none}.brand .logo{height:30px}.ib span{display:none}
 .fbar{padding:8px 12px;overflow-x:auto;flex-wrap:nowrap}.chips{flex-wrap:nowrap}
 .kpis{margin:8px 12px 0}.kpi{flex:1 1 45%;border-bottom:1px solid var(--ln)}
 .main{padding:10px 12px}
 .an-h{display:none}.an-r{grid-template-columns:22px 1fr;gap:8px}.an-c2{grid-column:2}.an-c3{grid-column:1/-1;overflow-x:auto}.an-c4{grid-column:1/-1;text-align:left}
 .an-c3 .pp{min-width:560px}
 .kb{flex-direction:column}.col{flex:none!important;max-height:none}
 .cu-k{grid-template-columns:1fr 1fr}.cu-l{grid-template-columns:1fr}.cu-hd{flex-wrap:wrap}
 .ch-g{grid-template-columns:repeat(auto-fill,minmax(140px,1fr))}
 .w4,.pl{grid-template-columns:1fr 1fr}.pl{grid-template-columns:1fr}
 .cl-g{font-size:.8em}.cl-e{font-size:.66em}
 .eq-r{grid-template-columns:30px 1fr 90px}.eq-b,.eq-l{display:none}
}
/* ===== tela do colaborador v2 ===== */
.cu2{max-width:1080px;margin:0 auto;width:100%}
.cu2-h{display:flex;align-items:center;gap:16px;margin:4px 0 14px}
.cu2-h h1{margin:0;font-size:1.7em;letter-spacing:-.02em}.cu2-h p{margin:3px 0 0;color:var(--mu);font-size:1.05em}.cu2-h p b{color:var(--tx)}.cu2-h p b.r{color:#C4001D}
.cu2-h .ib{margin-left:auto}
.av.md{width:60px;height:60px;font-size:1.25em;flex:none}
.cu2-k{display:flex;gap:22px;flex-wrap:wrap;padding:12px 16px;background:var(--pn);border:1px solid var(--ln);border-radius:12px;margin-bottom:22px;color:var(--mu)}
.cu2-k b{color:var(--tx);font-size:1.15em;margin-right:4px;font-variant-numeric:tabular-nums}.cu2-k .r b{color:#C4001D}
.cu2-s{margin-bottom:24px}
.cu2-s h2{font-size:1.05em;margin:0 0 10px;display:flex;align-items:center;gap:8px}
.cu2-s h2 span{font-size:.8em;border-radius:999px;padding:0 9px;background:var(--pn);border:1px solid var(--ln);color:var(--mu)}
.cu2-s.atr h2{color:#C4001D}.cu2-s.hoje h2{color:#A77A00}
.tk{display:grid;grid-template-columns:150px 1fr 170px;gap:18px;align-items:center;background:var(--pn);border:1px solid var(--ln);border-left:4px solid #A39A90;border-radius:12px;padding:16px 18px;margin-bottom:10px;cursor:pointer}
.tk:hover{border-color:var(--acc);border-left-color:inherit}
.tk.c{border-left-color:#DD0021}.tk.w{border-left-color:#E6B800}
.tk-l{display:flex;flex-direction:column;gap:2px;padding-right:14px;border-right:1px solid var(--ln)}
.tk-t{font-size:.74em;color:var(--mu);font-weight:600}.tk-n{font-size:1.6em;font-variant-numeric:tabular-nums;letter-spacing:-.02em;line-height:1.1}.tk-s{font-size:.8em;color:var(--mu)}
.tk-m{min-width:0}.tk-m h3{margin:0 0 6px;font-size:1.05em;font-weight:700}
.tk-w{display:flex;flex-wrap:wrap;gap:4px 18px;margin:0 0 10px;font-size:.9em}.tk-w span{white-space:nowrap}.tk-w i{font-style:normal;color:var(--mu);margin-right:5px}
.tk-a{display:flex;align-items:center;gap:10px;font-size:.86em;color:var(--mu);flex-wrap:wrap}.tk-a b{color:var(--tx);font-weight:600}
.tk-pb{width:90px;height:6px;border-radius:3px;background:var(--ln);overflow:hidden}.tk-pb i{display:block;height:100%;background:#F57F26}
.tk-d{text-align:right;display:flex;flex-direction:column;gap:3px}
.tk-dl{font-weight:700;font-size:1em}.tk.c .tk-dl{color:#C4001D}.tk.w .tk-dl{color:#A77A00}
.tk-dd{font-size:.8em;color:var(--mu)}
@media(max-width:820px){.tk{grid-template-columns:1fr;gap:10px}.tk-l{flex-direction:row;align-items:baseline;gap:8px;border:0;padding:0}.tk-d{text-align:left;flex-direction:row;gap:10px}.cu2-h{flex-wrap:wrap}.cu2-h .ib{margin-left:0}}
/* ===== situa&#231;&#227;o informada ===== */
.up-b{display:flex;align-items:center;gap:6px;flex-wrap:wrap;margin-top:8px;font-size:.84em;background:color-mix(in srgb,var(--uc) 10%,var(--pn));border:1px solid color-mix(in srgb,var(--uc) 35%,transparent);border-radius:8px;padding:5px 9px}
.up-b i,.up-h i,.up-op i{width:8px;height:8px;border-radius:50%;background:var(--uc);flex:none}
.up-b b{font-weight:700}.up-o{color:var(--tx)}.up-b em{font-style:normal;color:var(--mu);margin-left:auto;white-space:nowrap}
.an-c2 .up-b{margin-top:5px;font-size:.74em;padding:3px 7px}.an-c2 .up-o,.an-c2 .up-b em{display:none}
.up-n{color:var(--mu);font-size:.85em;margin:6px 0}
.up-btn{margin-top:6px;align-self:flex-end;font-weight:600;border-color:var(--acc);color:#B2540C}
.up-d{display:flex;flex-direction:column;gap:8px;align-items:flex-start;background:var(--pn2);border:1px solid var(--ln);border-radius:12px;padding:10px 12px}
.up-h{display:flex;flex-direction:column;gap:6px;width:100%}.up-h>div{display:flex;gap:8px;align-items:flex-start;font-size:.88em}.up-h i{margin-top:5px}.up-h em{display:block;font-style:normal;color:var(--mu);font-size:.85em}
.lg.up{align-items:stretch;width:min(460px,94vw)}.lg.up h3,.lg.up p{text-align:center}
.up-g{display:flex;flex-direction:column;gap:6px}
.up-op{flex-direction:row!important;align-items:center;gap:10px!important;border:1px solid var(--ln);border-radius:10px;padding:11px 12px;cursor:pointer;color:var(--tx)!important;font-size:.95em!important;margin:0!important}
.up-op input{position:absolute;opacity:0;pointer-events:none}.up-op:has(input:checked){border-color:var(--uc);background:color-mix(in srgb,var(--uc) 10%,var(--pn));box-shadow:0 0 0 1px var(--uc)}
.lg textarea{border-radius:10px;border:1px solid var(--ln);background:var(--pn2);padding:10px 12px;font:inherit;color:var(--tx);resize:vertical;outline:none}.lg textarea:focus{border-color:var(--acc)}
/* ===== integra&#231;&#245;es ===== */
.ig{border:1px solid var(--ln);border-radius:12px;padding:12px 14px;margin:10px 0;background:var(--pn)}
.ig.on{border-color:#f6c79e;background:#fffaf5}
.ig-h{display:flex;align-items:center;gap:10px}.ig-h>div{flex:1;display:flex;align-items:center;gap:8px;flex-wrap:wrap}
.ig p{margin:6px 0 0;color:var(--mu);font-size:.86em;line-height:1.45}
.ig-st{font-size:.72em;font-weight:700;border-radius:6px;padding:1px 8px;background:var(--pn2);color:var(--mu)}.ig-st.ok{background:#dcfce7;color:#15803D}.ig-st.er{background:#fde2e6;color:#b0001a}
.ig-f{display:grid;grid-template-columns:1fr 1fr;gap:8px;margin-top:10px}.ig-f label{display:flex;flex-direction:column;gap:3px;font-size:.78em;color:var(--mu);font-weight:600}
.ig-f label:first-child{grid-column:1/-1}
.ig-f input{height:34px;border-radius:8px;border:1px solid var(--ln);background:var(--pn);padding:0 10px;font:inherit;font-size:1.15em;color:var(--tx)}
.ig-b{display:flex;align-items:center;gap:10px;margin-top:10px;flex-wrap:wrap}.ig-e{color:#b0001a;font-size:.82em}.ig-t{color:var(--mu);font-size:.78em;margin-left:auto}
.sw2{position:relative;width:40px;height:22px;flex:none;cursor:pointer}.sw2 input{opacity:0;position:absolute}
.sw2 i{position:absolute;inset:0;border-radius:999px;background:#d6cfc5;transition:background .15s}.sw2 i:after{content:"";position:absolute;left:3px;top:3px;width:16px;height:16px;border-radius:50%;background:#fff;transition:transform .15s}
.sw2 input:checked+i{background:var(--acc)}.sw2 input:checked+i:after{transform:translateX(18px)}
.ch-adm{font-size:.7em;font-weight:700;background:var(--acc);color:#fff;border-radius:6px;padding:1px 8px}
/* ===== m&#225;quinas / ordens ===== */
.cat{display:inline-block;font-size:.68em;font-weight:600;color:#6b5a4a;background:#f3ece4;border-radius:6px;padding:1px 7px;vertical-align:middle;margin-left:2px}
.tk-l .cat{margin:6px 0 0;align-self:flex-start}
.mq{display:flex;flex-wrap:wrap;align-items:center;gap:6px;margin-top:8px}.mq-l{font-size:.74em;color:var(--mu);font-weight:600}
.mq-c{display:inline-flex;align-items:center;gap:6px;border:1px solid var(--ln);background:var(--pn);border-radius:8px;padding:4px 9px;font:inherit;font-size:.8em;font-weight:700;cursor:pointer;color:var(--tx)}
.mq-c span{font-weight:400;color:var(--mu)}.mq-c i{width:8px;height:8px;border-radius:50%;background:#16A34A}
.mq-c:hover{border-color:var(--acc)}.mq-c.bl{border-color:#f3a3ae;background:#fde2e6}.mq-c.bl i{background:#DD0021}
.mq-w{display:inline-block;font-size:.66em;font-weight:700;color:#fff;background:#DD0021;border-radius:6px;padding:1px 7px;vertical-align:middle}
.an-av.mqa{border-color:#f3a3ae;background:#fff5f6}.an-av.mqa svg{color:#C4001D}
.mq-al{background:#fde2e6;color:#7a0012;border-radius:8px;padding:8px 10px;font-size:.88em;margin-bottom:6px}
.nr{display:flex;flex-direction:column;gap:4px;border:1px solid var(--ln);border-radius:10px;padding:10px 12px;margin-top:8px;max-height:240px;overflow:auto}
.nr-h{font-weight:700;font-size:.88em;margin-bottom:2px}.nr-h small{color:var(--mu);font-weight:500}
.nr label,.no-m label{flex-direction:row!important;align-items:flex-start;gap:8px!important;font-weight:500!important;color:var(--tx)!important;font-size:.88em!important;margin:0!important}
.nr input,.no-m input{accent-color:var(--acc);margin-top:2px}
.lg.no{width:min(640px,96vw);max-height:92vh;overflow:auto}
.lg select{height:42px;border-radius:10px;border:1px solid var(--ln);background:var(--pn2);padding:0 10px;font:inherit;color:var(--tx)}
.no-2{display:grid;grid-template-columns:1fr 1fr;gap:10px;width:100%}
.no-s{font-size:.8em;font-weight:700;color:var(--mu);margin-top:10px}
.no-m{display:grid;grid-template-columns:1fr 1fr;gap:4px 12px;border:1px solid var(--ln);border-radius:10px;padding:10px 12px;max-height:150px;overflow:auto}
.no-m label.bl{opacity:.5}
.no-p{display:flex;gap:6px}.no-p input{flex:1;height:40px;border-radius:10px;border:1px solid var(--ln);background:var(--pn2);padding:0 10px;font:inherit;color:var(--tx)}
.no-pl{display:flex;flex-wrap:wrap;gap:6px;margin-top:6px}.no-pl span{font-size:.82em;background:var(--pn2);border:1px solid var(--ln);border-radius:8px;padding:3px 8px}.no-pl button{border:0;background:none;cursor:pointer;color:var(--mu);margin-left:4px}
.vq{width:100%}.vq summary{cursor:pointer;font-size:.85em;font-weight:600;color:#B2540C;margin:4px 0}
.mqv{flex:1;min-height:0;overflow:auto}
.mqv-bar{display:flex;align-items:center;gap:10px;margin-bottom:14px}.mqv-bar h2{margin:0;font-size:1.3em}.mqv-bar p{margin:2px 0 0;color:var(--mu)}.mqv-bar b.r{color:#C4001D}
.mqv-g{display:grid;grid-template-columns:repeat(auto-fill,minmax(270px,1fr));gap:10px}
.mqk{background:var(--pn);border:1px solid var(--ln);border-top:4px solid #16A34A;border-radius:12px;padding:12px 14px;display:flex;flex-direction:column;gap:4px}
.mqk.bl{border-top-color:#DD0021;background:#fffafa}
.mqk-h{display:flex;align-items:center;justify-content:space-between}.mqk-h b{font-size:1.1em}
.mqk-s{font-size:.72em;font-weight:700;border-radius:6px;padding:1px 8px;background:#dcfce7;color:#15803D}.mqk.bl .mqk-s{background:#fde2e6;color:#b0001a}
.mqk-n{font-weight:600}.mqk-m{font-size:.8em;color:var(--mu)}
.mqk-o{font-size:.82em;margin-top:4px;padding-top:6px;border-top:1px dashed var(--ln)}.mqk-o em{display:block;font-style:normal;color:var(--mu);font-size:.9em;margin-top:2px}
.mqk-b{margin-top:auto;padding-top:8px}
.mqv-t{margin:22px 0 10px;font-size:1.05em;display:flex;align-items:center;gap:8px}.mqv-t span{font-size:.8em;border:1px solid var(--ln);border-radius:999px;padding:0 9px;color:var(--mu)}
.mqv .gw{max-height:none}
.nr input,.no-m input,.vq input{height:auto!important;width:auto!important;padding:0!important;flex:none}
#bNova{flex:none;white-space:nowrap}
.top>*{flex-shrink:0}.top .tbf{flex-shrink:1;min-width:0}.top .views{flex-shrink:1;min-width:0;overflow-x:auto}
@media(max-width:1700px){#bTv span,#bCfg span,#bCm span:not(.av){display:none}.tbf .srch{flex:0 1 170px}#fper{max-width:120px}}
@media(max-width:1500px){.views button{padding:5px 8px}.views button svg{display:none}.brand .logo{height:30px}}

/* ===== cabecalho em duas linhas ===== */
@media(min-width:900px){.top .views{overflow:visible!important;flex-shrink:0}}
.views button{white-space:nowrap}
.fbar .srch{flex:0 1 360px;width:360px}
.top .views::-webkit-scrollbar{display:none}
.fbar{display:flex;align-items:center;gap:10px;flex-wrap:wrap}
.fbar .tbf{flex:0 1 auto}
.fchips{display:flex;align-items:center;gap:8px;flex-wrap:wrap;flex:1 1 auto;min-width:0}
html[data-view=painel] .fchips,html[data-view=painel] .kpis{display:none!important}
/* ===== visao geral ===== */
.vg{flex:1;min-height:0;overflow:auto;display:flex;flex-direction:column;gap:14px;padding-bottom:8px}
.vg .box{padding:16px 18px}
.bh{display:flex;align-items:center;gap:10px;margin-bottom:12px;flex-wrap:wrap}
.bh h3{margin:0;font-size:1em;font-weight:650;letter-spacing:-.005em}
.bh-s{color:var(--mu);font-size:.86em;margin-left:auto}
.vg-h{display:flex;align-items:flex-end;gap:16px;padding:4px 2px 0}
.vg-h>div{flex:1;min-width:0}
.vg-d{color:var(--mu);font-size:.88em}
.vg-h h2{margin:2px 0 2px;font-size:1.55em;font-weight:700;letter-spacing:-.015em}
.vg-h p{margin:0;color:var(--tx);font-size:1.02em;line-height:1.5}
.vg-h p b{font-weight:700}.t-at{color:#C4001D}.t-ri{color:#B45309}
.vg-s{display:grid;grid-template-columns:repeat(4,1fr);gap:12px}
.vg-t{all:unset;box-sizing:border-box;cursor:pointer;background:var(--pn);border:1px solid var(--ln);border-radius:12px;padding:14px 16px 13px;display:flex;flex-direction:column;gap:2px;position:relative;transition:border-color .15s,background .15s}
.vg-t:before{content:"";position:absolute;left:16px;top:17px;width:9px;height:9px;border-radius:50%;background:var(--c)}
.vg-t:hover{border-color:var(--c)}
.vg-t:focus-visible{outline:2px solid var(--acc);outline-offset:2px}
.vg-tl{padding-left:16px;font-size:.9em;font-weight:600;color:var(--tx)}
.vg-tn{font-size:2.1em;font-weight:750;font-variant-numeric:tabular-nums;line-height:1.15;color:var(--c)}
.vg-t[style*="1F1F22"] .vg-tn{color:var(--tx)}
.vg-ts{font-size:.84em;color:var(--mu)}
.vg-g1{display:grid;grid-template-columns:minmax(0,1.35fr) minmax(0,1fr);gap:14px;align-items:start}
.vg-c{display:flex;flex-direction:column;gap:14px;min-width:0}
.vg-g2{display:grid;grid-template-columns:minmax(0,1.35fr) minmax(0,1fr);gap:14px}
.vg-g3{display:grid;grid-template-columns:1fr 1fr;gap:14px}
.seg-t{display:flex;gap:2px;margin-left:auto;background:var(--bg2);border:1px solid var(--ln);border-radius:8px;padding:2px}
.seg-t button{border:0;background:none;border-radius:6px;padding:5px 10px;cursor:pointer;color:var(--mu);font-weight:600;font-size:.88em;display:flex;gap:6px;align-items:center}
.seg-t button b{font-weight:700;color:var(--tx);font-variant-numeric:tabular-nums}
.seg-t button.on{background:var(--pn);color:var(--tx);box-shadow:0 1px 2px #0000001a}
.ai-l{display:flex;flex-direction:column}
.ai{display:flex;align-items:center;gap:12px;padding:11px 4px 11px 0;border-top:1px solid var(--ln);cursor:pointer;position:relative}
.ai:first-child{border-top:0}
.ai:hover{background:var(--pn2)}
.ai:focus-visible{outline:2px solid var(--acc);outline-offset:-2px}
.ai-bar{width:3px;align-self:stretch;border-radius:3px;flex:none}
.ai-m{flex:1;min-width:0}
.ai-k{font-size:.8em;color:var(--mu);display:flex;align-items:center;gap:10px;font-variant-numeric:tabular-nums}
.ai-st{display:inline-flex;align-items:center;gap:5px}
.ai-st i{width:7px;height:7px;border-radius:50%}
.ai-t{font-weight:600;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;margin:1px 0}
.ai-x{font-size:.85em;color:var(--mu);white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.ai-r{display:flex;flex-direction:column;align-items:flex-end;gap:6px;flex:none}
.ai-w{display:flex;align-items:center;gap:6px;font-size:.85em;color:var(--mu)}
.ai-w .nd{font-style:normal}
.sb{font-size:.8em;font-weight:650;padding:3px 8px;border-radius:6px;white-space:nowrap;font-variant-numeric:tabular-nums}
.sb-atras{background:#FDE7EA;color:#B0001A}.sb-risco{background:#FEF3D7;color:#92400E}.sb-noprazo{background:#E4F6EA;color:#166534}.sb-ok{background:#EEECE9;color:#3F3D3A}.sb-cx{background:#EEECE9;color:#76716b}
html[data-theme=dark] .sb-atras{background:#4a0d17;color:#ff9aa8}html[data-theme=dark] .sb-risco{background:#45300a;color:#fcd78a}html[data-theme=dark] .sb-noprazo{background:#0f3a20;color:#8be3a8}
.sug{border:1px dashed var(--acc);background:none;color:var(--acc);border-radius:6px;padding:3px 8px;font-size:.92em;font-weight:600;cursor:pointer;white-space:nowrap}
.sug:hover{background:var(--acc);color:#fff;border-style:solid}
.more{border:0;background:none;color:var(--acc);font-weight:600;cursor:pointer;padding:10px 0 0;font-size:.9em}
.vg-ok{color:var(--mu);padding:18px 0;text-align:center}
.vg-n{color:var(--mu);font-size:.88em;margin:0 0 8px}.vg-n b{color:var(--tx)}
.et-bar{display:flex;height:10px;border-radius:5px;overflow:hidden;gap:2px;margin-bottom:10px;background:var(--bg2)}
.et-bar i{display:block;min-width:4px}
.et-l{display:flex;flex-direction:column}
.et-i{all:unset;box-sizing:border-box;display:grid;grid-template-columns:10px minmax(0,1fr) auto 44px;grid-template-rows:auto auto;column-gap:10px;padding:8px 6px;border-radius:8px;cursor:pointer;align-items:center}
.et-i:hover{background:var(--pn2)}
.et-i:focus-visible{outline:2px solid var(--acc)}
.et-c{width:10px;height:10px;border-radius:3px;grid-row:span 2}
.et-n{font-weight:600}
.et-q{font-weight:700;font-size:1.1em;text-align:right;font-variant-numeric:tabular-nums}
.et-p{color:var(--mu);font-size:.82em;text-align:right;font-variant-numeric:tabular-nums}
.et-m{grid-column:2/5;font-size:.82em;color:var(--mu)}
.et-m em{font-style:normal;color:#C4001D;font-weight:600}
.eq2{display:flex;flex-direction:column;gap:6px}
.eq2-r{display:grid;grid-template-columns:22px 92px minmax(0,1fr) 22px 80px;gap:8px;align-items:center;font-size:.9em}
.eq2-n{white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.eq2-b{height:6px;background:var(--bg2);border-radius:3px;overflow:hidden}
.eq2-b i{display:block;height:100%;background:#9C958D;border-radius:3px}
.eq2-r.hi .eq2-b i{background:var(--acc)}
.eq2-v{text-align:right;font-weight:700;font-variant-numeric:tabular-nums}
.eq2-l{color:var(--mu);font-size:.86em;text-align:right}
.eq2-r.lo .eq2-n{color:var(--mu)}
.lg2{margin-left:auto;display:flex;align-items:center;gap:6px;color:var(--mu);font-size:.84em}
.lg2 i{width:9px;height:9px;border-radius:2px;display:inline-block;margin-left:6px}
.vg-ch{width:100%;height:auto;display:block}
.hb2{display:grid;grid-template-columns:minmax(0,1.3fr) minmax(0,1fr) 40px;gap:10px;align-items:center;padding:5px 0;font-size:.9em}
.hb2 .t{white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.hb2 .b{height:6px;background:var(--bg2);border-radius:3px;overflow:hidden}
.hb2 .b i{display:block;height:100%;background:#9C958D;border-radius:3px}
.hb2.gar .b i{background:var(--acc)}.hb2.gar .t{font-weight:600}
.hb2 .v{text-align:right;font-weight:600;font-variant-numeric:tabular-nums}
@media(max-width:1100px){.vg-s{grid-template-columns:1fr 1fr}.vg-g1,.vg-g2,.vg-g3{grid-template-columns:1fr}}
@media(max-width:600px){.vg-h{flex-direction:column;align-items:stretch}.eq2-r{grid-template-columns:22px 80px minmax(0,1fr) 22px}.eq2-l{display:none}.ai{flex-wrap:wrap}.ai-r{flex-direction:row;width:100%;justify-content:space-between;padding-left:15px}}

/* ===== situacao do servico ===== */
.up-du{color:var(--mu);font-size:.95em}
.ai-u{font-size:.84em;margin-top:4px;display:flex;align-items:center;gap:6px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.ai-u i{width:7px;height:7px;border-radius:50%;background:var(--uc);flex:none}
.ai-u em{font-style:normal;color:var(--mu)}
.ai-u.nd{color:var(--mu);font-style:italic}
.lg.up{width:min(560px,94vw)}
.up-cur{font-size:.9em;color:var(--mu)}
.up-op span{flex:1}.up-op small{color:var(--mu);font-size:.8em;font-variant-numeric:tabular-nums}
.up-g{max-height:46vh;overflow:auto;padding:2px}
.up-2{display:grid;grid-template-columns:1fr 1fr;gap:10px}
.up-2 select,.up-2 input{width:100%;height:36px;border:1px solid var(--ln);border-radius:8px;background:var(--pn);padding:0 8px}
.up-err{color:#C4001D;font-size:.88em;min-height:1.2em}
.up-d .us{width:100%}
.us-bar{display:flex;height:8px;border-radius:4px;overflow:hidden;gap:2px;margin:2px 0 8px}
.us-lg{display:flex;flex-wrap:wrap;gap:6px 14px;font-size:.82em;color:var(--mu);margin-bottom:10px}
.us-lg span{display:flex;align-items:center;gap:5px}.us-lg i{width:8px;height:8px;border-radius:2px}.us-lg b{color:var(--tx);font-weight:600}
.us-tw{overflow-x:auto;border:1px solid var(--ln);border-radius:10px;background:var(--pn)}
.us-t{border-collapse:collapse;width:100%;font-size:.82em;min-width:720px}
.us-t th{text-align:left;font-weight:600;color:var(--mu);padding:7px 9px;border-bottom:1px solid var(--ln);white-space:nowrap;background:var(--bg2)}
.us-t td{padding:7px 9px;border-bottom:1px solid var(--ln);vertical-align:top;white-space:nowrap;font-variant-numeric:tabular-nums}
.us-t tr:last-child td{border-bottom:0}
.us-t td.us-o{white-space:normal;min-width:180px;color:var(--tx)}
.us-t tr.at td{background:color-mix(in srgb,var(--acc) 7%,var(--pn))}
.us-now{font-weight:700;color:var(--acc)}
.us-s{display:inline-flex;align-items:center;gap:6px;font-weight:600}.us-s i{width:8px;height:8px;border-radius:50%;background:var(--uc)}.us-s small{color:var(--mu);font-weight:500}
.sc-l{display:flex;flex-direction:column;gap:6px;margin:10px 0}
.sc-h,.sc-r{display:grid;grid-template-columns:34px minmax(0,1fr) 78px 104px 36px 50px 34px;gap:6px;align-items:center}
.sc-h{font-size:.78em;color:var(--mu);font-weight:600}
.sc-r input[type=text],.sc-r select{height:32px;border:1px solid var(--ln);border-radius:8px;background:var(--pn);padding:0 8px;min-width:0}
.sc-r input[type=color]{width:30px;height:28px;border:0;background:none;padding:0}
.sc-r input[type=checkbox]{accent-color:var(--acc);justify-self:center}
</style>
</head>
<body>
<div class="splash" id="splash" aria-hidden="true">
 <div class="sp-in">
  <svg class="sp-m" viewBox="4 4 40 40"><rect class="sp-bg" x="4" y="4" width="40" height="40" rx="10" fill="#1F1F22"/><path class="sp-s" d="M33 14 H21 a5 5 0 0 0 0 10 h6 a5 5 0 0 1 0 10 H15" fill="none" stroke="#F57F26" stroke-width="3.6" stroke-linecap="round"/><circle class="sp-d1" cx="33" cy="14" r="3" fill="#FFF200"/><circle class="sp-d2" cx="15" cy="34" r="3" fill="#FFF200"/></svg>
  <div class="sp-w"><b>Syn</b><i>tech</i></div>
  <div class="sp-sub">Gest&#227;o de produ&#231;&#227;o, servi&#231;os e seguran&#231;a</div>
  <div class="sp-ln"><i></i></div>
 </div>
</div>
<div class="load" id="load"></div>
<div class="app">
 <header class="top">
  <div class="syn" id="syn" title="Syntech - Gest&#227;o de produ&#231;&#227;o, servi&#231;os e seguran&#231;a"></div>
  <nav class="views" id="views"></nav>
  <div class="sp"></div>
  <div class="brand" id="brand"></div>
  <div class="live"><span class="lbl" id="upd">-</span><span class="clock" id="clock"></span></div>
  <button class="ib pri" id="bNova" style="display:none">+ Nova ordem</button>
  <button class="ib cmb" id="bCm" title="Alternar entre a tela dos colaboradores e a vis&#227;o do gestor"></button>
  <button class="ib" id="bRef" title="Atualizar (R)"></button>
  <button class="ib" id="bTv" title="Modo TV / tela cheia (F)"></button>
  <button class="ib" id="bCfg" title="Personalizar"></button>
 </header>
 <div class="fbar"><div class="tbf" id="tbf"></div><div class="fchips" id="fbar"></div></div>
 <div class="kpis" id="kpis"></div>
 <main class="main" id="main"></main>
</div>
<div class="ov" id="ov"></div>
<aside class="dr" id="dr"></aside>
<aside class="dr cfg" id="cfgP"></aside>
<div class="toast" id="toast"></div>
<script>
(function(){
"use strict";
/* =====================================================================
   SmartLine - Syntech: gest\u00e3o de produ\u00e7\u00e3o, servi\u00e7os e seguran\u00e7a - Sankhya
   Somente leitura: nenhuma instru\u00e7\u00e3o de escrita no banco.
   Configura\u00e7\u00e3o salva em localStorage (chave LS) por navegador.
   ===================================================================== */
var LS = "smartline.sup.v4";
var LOGO_PADRAO = "data:image/png;base64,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";
var LOGO_CLARO = "data:image/png;base64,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";
var BRAND = {laranja:"#F57F26", amarelo:"#FFF200", vermelho:"#DD0021"};
var VERSION = "1.0";

/* ---------- \u00edcones ---------- */
var IC = {
  kanban:'<rect x="3" y="3" width="5" height="18" rx="1"/><rect x="10" y="3" width="5" height="12" rx="1"/><rect x="17" y="3" width="4" height="8" rx="1"/>',
  grid:'<rect x="3" y="4" width="18" height="16" rx="2"/><path d="M3 9h18M3 14h18M9 4v16"/>',
  panel:'<path d="M3 12h4l3-8 4 16 3-8h4"/>',
  ref:'<path d="M21 12a9 9 0 1 1-3-6.7L21 8"/><path d="M21 3v5h-5"/>',
  tv:'<rect x="2" y="4" width="20" height="13" rx="2"/><path d="M8 21h8M12 17v4"/>',
  cfg:'<circle cx="12" cy="12" r="3"/><path d="M19.4 15a1.7 1.7 0 0 0 .3 1.8l.1.1a2 2 0 1 1-2.8 2.8l-.1-.1a1.7 1.7 0 0 0-1.8-.3 1.7 1.7 0 0 0-1 1.5V21a2 2 0 1 1-4 0v-.1a1.7 1.7 0 0 0-1.1-1.5 1.7 1.7 0 0 0-1.8.3l-.1.1a2 2 0 1 1-2.8-2.8l.1-.1a1.7 1.7 0 0 0 .3-1.8 1.7 1.7 0 0 0-1.5-1H3a2 2 0 1 1 0-4h.1a1.7 1.7 0 0 0 1.5-1.1 1.7 1.7 0 0 0-.3-1.8l-.1-.1a2 2 0 1 1 2.8-2.8l.1.1a1.7 1.7 0 0 0 1.8.3H9a1.7 1.7 0 0 0 1-1.5V3a2 2 0 1 1 4 0v.1a1.7 1.7 0 0 0 1 1.5 1.7 1.7 0 0 0 1.8-.3l.1-.1a2 2 0 1 1 2.8 2.8l-.1.1a1.7 1.7 0 0 0-.3 1.8V9a1.7 1.7 0 0 0 1.5 1H21a2 2 0 1 1 0 4h-.1a1.7 1.7 0 0 0-1.5 1z"/>',
  srch:'<circle cx="11" cy="11" r="7"/><path d="m21 21-4.3-4.3"/>',
  user:'<circle cx="12" cy="8" r="4"/><path d="M4 21a8 8 0 0 1 16 0"/>',
  cal:'<rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/>',
  box:'<path d="M21 8 12 3 3 8v8l9 5 9-5z"/><path d="m3 8 9 5 9-5M12 13v8"/>',
  money:'<path d="M12 2v20M17 6H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/>',
  x:'<path d="M18 6 6 18M6 6l12 12"/>',
  ext:'<path d="M15 3h6v6M10 14 21 3M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6"/>',
  dl:'<path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4M7 10l5 5 5-5M12 15V3"/>',
  alert:'<path d="M10.3 3.9 1.8 18a2 2 0 0 0 1.7 3h17a2 2 0 0 0 1.7-3L13.7 3.9a2 2 0 0 0-3.4 0z"/><path d="M12 9v4M12 17h.01"/>',
  drag:'<circle cx="9" cy="6" r="1"/><circle cx="15" cy="6" r="1"/><circle cx="9" cy="12" r="1"/><circle cx="15" cy="12" r="1"/><circle cx="9" cy="18" r="1"/><circle cx="15" cy="18" r="1"/>',
  copy:'<rect x="9" y="9" width="13" height="13" rx="2"/><path d="M5 15H4a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h9a2 2 0 0 1 2 2v1"/>',
  db:'<ellipse cx="12" cy="5" rx="9" ry="3"/><path d="M3 5v14c0 1.7 4 3 9 3s9-1.3 9-3V5M3 12c0 1.7 4 3 9 3s9-1.3 9-3"/>'
};
function ic(n){return '<svg class="i" viewBox="0 0 24 24">'+(IC[n]||'')+'</svg>';}

/* ---------- utilidades ---------- */
function $(id){return document.getElementById(id);}
function h(s){return s==null?"":String(s).replace(/[&<>"']/g,function(c){return {"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[c];});}
function num(v){var n=parseFloat(v);return isNaN(n)?0:n;}
function fN(v,d){return num(v).toLocaleString("pt-BR",{minimumFractionDigits:d||0,maximumFractionDigits:d||0});}
function fR(v){return num(v).toLocaleString("pt-BR",{style:"currency",currency:"BRL"});}
function fRk(v){v=num(v);if(Math.abs(v)>=1e6)return "R$ "+fN(v/1e6,1)+" mi";if(Math.abs(v)>=1e4)return "R$ "+fN(v/1e3,1)+" mil";return fR(v);}
function pD(s){if(!s)return null;var m=String(s).match(/(\d{4})-(\d{2})-(\d{2})/);if(m)return new Date(+m[1],+m[2]-1,+m[3]);m=String(s).match(/(\d{2})\/(\d{2})\/(\d{4})/);if(m)return new Date(+m[3],+m[2]-1,+m[1]);return null;}
function fD(s){var d=pD(s);return d?("0"+d.getDate()).slice(-2)+"/"+("0"+(d.getMonth()+1)).slice(-2)+"/"+d.getFullYear():"";}
function iso(d){return d.getFullYear()+"-"+("0"+(d.getMonth()+1)).slice(-2)+"-"+("0"+d.getDate()).slice(-2);}
function today0(){var d=new Date();d.setHours(0,0,0,0);return d;}
function daysSince(s){var d=pD(s);if(!d)return 0;return Math.max(0,Math.round((today0()-d)/864e5));}
function norm(s){return String(s||"").normalize("NFD").replace(/[\u0300-\u036f]/g,"").toLowerCase().replace(/[^a-z0-9/ ]/g," ").replace(/\s+/g," ").trim();}
function clone(o){return JSON.parse(JSON.stringify(o));}
function sqlStr(s){return "'"+String(s).replace(/'/g,"''")+"'";}
function sqlDate(s){if(!/^\d{4}-\d{2}-\d{2}$/.test(s))throw new Error("Data inv\u00e1lida: "+s);return "TO_DATE('"+s+"','YYYY-MM-DD')";}
function ident(s){s=String(s||"").toUpperCase().trim();return /^[A-Z_][A-Z0-9_$#]{0,29}$/.test(s)?s:"";}
function toast(t){var e=$("toast");e.textContent=t;e.classList.add("on");clearTimeout(toast.t);toast.t=setTimeout(function(){e.classList.remove("on");},2200);}
function loadBar(p){var e=$("load");e.style.width=p+"%";if(p>=100)setTimeout(function(){e.style.width="0";},350);}

/* ---------- configura\u00e7\u00e3o padr\u00e3o ---------- */
var CAB_KEYS=[
 ["op",'N\u00famero Ordem de Produ\u00e7\u00e3o',1,["numero op","nro op","nr op","n op","num op","op"]],
 ["status","Status",1,["status","situacao"]],
 ["data","Data",1,["data","dt op","data op"]],
 ["codemp",'C\u00f3digo Empresa',0,["cod empresa","empresa","codemp"]],
 ["codparc",'C\u00f3digo Parceiro',0,["cod parceiro","parceiro","codparc"]],
 ["codprod",'C\u00f3digo do produto acabado',1,["cod pa","pa","produto acabado","cod produto","codprod"]],
 ["qtd",'Quantidade',0,["qtd","quantidade","qtde"]],
 ["obs","Observa\u00e7\u00e3o",0,["observacao","obs","observacoes"]],
 ["custo","Custo Total",0,["custo total","vlr custo","custo"]],
 ["vlrserv","Valor Servi\u00e7o",0,["valor servico","vlr servico"]],
 ["nuorc",'N\u00famero do Or\u00e7amento',0,["nr orcamento","orcamento","nro orcamento"]],
 ["nusol",'N\u00famero da Solicita\u00e7\u00e3o de Material',0,["nr solicitacao material","solicitacao material","solicitacao"]],
 ["nunfmp",'N\u00famero \u00fanico da nota de mat\u00e9ria-prima',0,["nr unico nf reclas mp","nf reclas mp","reclas mp"]],
 ["nunfpa",'N\u00famero \u00fanico da nota de produto acabado',0,["nr unico nf reclas pa","nf reclas pa","reclas pa"]],
 ["resp","Respons\u00e1vel atual",0,["responsavel","resp","cod responsavel","montador","tecnico","usuario responsavel"]],
 ["prazo","Prazo / Data prevista",0,["prazo","data prevista","dt prevista","previsao","previsao entrega","prazo entrega","data entrega","dt entrega"]],
 ["obra","Obra",0,["obra","nome da obra","descricao obra","local obra"]],
 ["nuos",'N\u00famero da Ordem de Servi\u00e7o',0,["nr os","nro os","os","ordem servico"]],
 ["codusu",'C\u00f3digo Usu\u00e1rio Inclus\u00e3o',0,["cod usuario inclusao","usuario inclusao","usuario"]],
 ["dhinc","Data/Hora Inclus\u00e3o",0,["data/hora inclusao","data hora inclusao","dh inclusao","dt inclusao"]]
];
var OS_KEYS=[
 ["numos",'N\u00famero da Ordem de Servi\u00e7o',1,["numero os","nro os","nr os","numos","n os","os"]],
 ["sit","Situa\u00e7\u00e3o",0,["situacao","status","situacao os"]],
 ["dtaber","Data de abertura",0,["data abertura","dt abertura","dh chamada","data chamada","abertura","dh abertura"]],
 ["dtprev","Data prevista",0,["data prevista","previsao","dt previsao","prazo"]],
 ["dtfech","Data de fechamento",0,["data fechamento","dt fechamento","fechamento","encerramento","dh fechamento","data conclusao"]],
 ["resp","Respons\u00e1vel / t\u00e9cnico",0,["responsavel","tecnico","cod responsavel","executante"]]
];
var ITE_KEYS=[
 ["op",'N\u00famero Ordem de Produ\u00e7\u00e3o (v\u00ednculo)',1,["numero op","nro op","nr op","op"]],
 ["seq","Sequ\u00eancia",0,["sequencia","seq"]],
 ["codprod",'C\u00f3digo da mat\u00e9ria-prima',1,["cod mp","mp","materia prima","cod produto","codprod","produto"]],
 ["qtdunit",'Quantidade Unit',0,["qtd unit","qtd unitaria","quantidade unitaria"]],
 ["qtdtot",'Quantidade Total',0,["qtd total","quantidade total"]],
 ["vlrunit","Valor Custo Unit.",0,["valor custo unit","custo unit","vlr unit"]],
 ["vlrtot","Valor Custo Total",0,["valor custo total","custo total","vlr total"]],
 ["codlocal",'C\u00f3digo Local',0,["cod local","local","codlocal"]]
];
var PALETTE=["#F57F26","#2f80ed","#16a34a","#e11d48","#f59e0b","#7c3aed","#0891b2","#ea580c","#0f766e","#db2777","#475569"];
/* etapas em tons frios; cores quentes ficam reservadas para a situa\u00e7\u00e3o (aten\u00e7\u00e3o/cr\u00edtico) */
function guessColor(lbl,i){var n=norm(lbl);
 if(/cancel/.test(n))return "#A39A90";if(/conclu|finaliz|encerr|entreg|fatur/.test(n))return "#16A34A";
 if(/planej|aberto|novo/.test(n))return "#7A726A";if(/aguard|pend|espera|falta/.test(n))return "#0EA5E9";
 if(/teste|inspec|qualid/.test(n))return "#7C3AED";if(/mont|produ|exec|andamento|fabric/.test(n))return "#2563EB";
 return ["#0891B2","#4F46E5","#0D9488","#6366F1","#0284C7"][i%5];}
function isFinalGuess(lbl){return /conclu|finaliz|encerr|cancel|entreg|fatur/.test(norm(lbl));}

var DEF={
 title:"Syntech", subtitle:"Gest\u00e3o de produ\u00e7\u00e3o, servi\u00e7os e seguran\u00e7a", theme:"light", accent:"#F57F26", dens:"normal", fs:1, colW:300,
 view:"painel", period:"365", dIni:"", dFim:"",
 warnDays:15, critDays:45, refreshSec:120, tvRotate:0, cycleSec:15, fit:true, cycleFinals:false, tvCycle:true, tvColab:true, equipe:[], wr:{on:false,entity:"",tipo:"cod"}, inicio:"colab", kioskSec:90, prazoPadrao:30,
 kanbanLimit:60, hideFinalDays:30,
 resourceId:"", perfil:"gestor",
 statuses:{},
 cardFields:{prazo:true,resp:true,obra:true,fluxo:true,pa:true,parc:true,data:true,custo:true,qtd:true,obs:true,emp:false,usu:false,orc:false},
 kpis:{hoje:true,semresp:true,os:true,total:true,abertas:true,atras:true,crit:true,custo:true,concl:true,ticket:false,idade:true},
 cols:[["op",1],["status",1],["data",1],["idade",1],["codprod",1],["descrprod",1],["qtd",1],["nomeparc",1],["custo",1],["vlrserv",0],["nomefantasia",1],["obs",1],["nuorc",0],["nusol",0],["nuos",0],["nomeusu",0],["dhinc",0],["itens",0]],
 map:{cab:{table:""},ite:{table:""},os:{table:""}}
};
var COLDEF={op:["Ordem de Produ\u00e7\u00e3o","n"],status:["Status",""],data:["Data",""],idade:["Idade (d)","n"],codprod:['C\u00f3digo do produto acabado',"n"],descrprod:['Descri\u00e7\u00e3o do produto acabado',""],qtd:['Quantidade',"n"],nomeparc:["Parceiro",""],custo:["Custo Total","n"],vlrserv:["Valor Servi\u00e7o","n"],nomefantasia:["Empresa",""],obs:["Observa\u00e7\u00e3o",""],nuorc:['N\u00famero do Or\u00e7amento',"n"],nusol:['N\u00famero da Solicita\u00e7\u00e3o de Material',"n"],nuos:['N\u00famero da Ordem de Servi\u00e7o',"n"],nomeusu:["Usu\u00e1rio Inclus\u00e3o",""],dhinc:["Inclus\u00e3o",""],itens:["Itens","n"]};

function loadCfg(){var c=clone(DEF);try{var s=JSON.parse(localStorage.getItem(LS)||"null");if(s){for(var k in s){if(typeof s[k]==="object"&&s[k]&&!Array.isArray(s[k])&&c[k]&&typeof c[k]==="object"&&!Array.isArray(c[k])){for(var j in s[k])c[k][j]=s[k][j];}else c[k]=s[k];}}}catch(e){}
 /* novas colunas adicionadas em vers\u00f5es futuras */
 var have={};c.cols.forEach(function(x){have[x[0]]=1;});DEF.cols.forEach(function(x){if(!have[x[0]])c.cols.push([x[0],0]);});
 return c;}
function saveCfg(){try{localStorage.setItem(LS,JSON.stringify(C));}catch(e){toast("N\u00e3o foi poss\u00edvel salvar a configura\u00e7\u00e3o");}}

var C=loadCfg();
if(!C.v7){C.v7=1;C.kpis.total=false;C.kpis.custo=false;}
if(!C.v6){C.v6=1;C.inicio="colab";}
if(!C.v5){C.v5=1;C.view="andamento";}
var S={fx:"",calM:null,cuTab:"tudo",sel:{},cm:false,cmWho:null,os:{},osSit:{},osOk:false,andSort:"risco",andLim:150,notas:{},notasOk:false,rows:[],opts:[],demo:false,loading:false,last:null,q:"",fSt:{},fEmp:"",onlyLate:false,sort:["op",-1],gridLimit:300,colMin:{},cfgTab:"aparencia",timer:null,tvTimer:null};

/* ---------- camada de dados (Sankhya executeQuery) ---------- */
var HAS_SNK = typeof window.executeQuery==="function";
var qChain = Promise.resolve();
function q(sql){
 /* fila serializada: nunca dispara consultas concorrentes na mesma sess\u00e3o Oracle */
 var p = qChain.then(function(){return new Promise(function(ok,ko){
   try{
     window.executeQuery(sql,[],function(v){try{ok(typeof v==="string"?JSON.parse(v):(v||[]));}catch(e){ko(e);}},function(e){ko(new Error(typeof e==="string"?e:(e&&e.message)||"Erro na consulta"));});
   }catch(e){ko(e);}
 });});
 qChain = p.catch(function(){});
 return p;}
function up(o){var r={};for(var k in o)r[k.toUpperCase()]=o[k];return r;}
function qAll(sqlBase,orderBy){
 /* pagina\u00e7\u00e3o por ROWNUM em blocos de 1000 */
 var out=[],page=0,size=1000;
 function next(){
  var a=page*size,b=a+size;
  var sql="SELECT * FROM (SELECT X.*, ROWNUM RN__ FROM ("+sqlBase+" ORDER BY "+orderBy+") X WHERE ROWNUM <= "+b+") WHERE RN__ > "+a;
  return q(sql).then(function(rs){rs=rs.map(up);out=out.concat(rs);loadBar(Math.min(90,20+page*15));if(rs.length===size&&page<30){page++;return next();}return out;});
 }
 return next();}

function M(t,k){var v=C.map[t]&&C.map[t][k];return ident(v);}
function col(t,k,alias,expr){var f=M(t,k);if(!f)return "NULL "+alias;return (expr?expr.replace("#",alias.charAt(0)==="I"?"I."+f:"C."+f):("C."+f))+" "+alias;}
function mapOk(){var ok=ident(C.map.cab.table);CAB_KEYS.forEach(function(k){if(k[2]&&!M("cab",k[0]))ok=false;});return !!ok;}
function iteOk(){var ok=ident(C.map.ite.table);ITE_KEYS.forEach(function(k){if(k[2]&&!M("ite",k[0]))ok=false;});return !!ok;}

function periodRange(){
 var p=C.period,t=today0(),ini=null,fim=null;
 if(p==="custom"){ini=C.dIni||null;fim=C.dFim||null;}
 else if(p==="ano"){ini=t.getFullYear()+"-01-01";}
 else if(p!=="all"){var d=new Date(t);d.setDate(d.getDate()-parseInt(p,10));ini=iso(d);}
 return [ini,fim];}

function buildCabSQL(opOnly){
 var T=ident(C.map.cab.table), r=opOnly?[null,null]:periodRange(), w=[];
 var fOp=M("cab","op"), fDt=M("cab","data");
 var sel=[
  "C."+fOp+" OP",
  col("cab","status","STATUS"),
  "TO_CHAR(C."+fDt+",'YYYY-MM-DD') DATA",
  col("cab","codemp","CODEMP"),
  col("cab","codparc","CODPARC"),
  "C."+M("cab","codprod")+" CODPROD",
  col("cab","qtd","QTD"),
  M("cab","obs")?"SUBSTR(C."+M("cab","obs")+",1,400) OBS":"NULL OBS",
  col("cab","custo","CUSTO"),
  col("cab","vlrserv","VLRSERV"),
  col("cab","nuorc","NUORC"),
  col("cab","nusol","NUSOL"),
  col("cab","nuos","NUOS"),
  col("cab","nunfmp","NUNFMP"),
  col("cab","nunfpa","NUNFPA"),
  M("cab","resp")?"SUBSTR(TO_CHAR(C."+M("cab","resp")+"),1,80) RESP, (SELECT MAX(U2.NOMEUSU) FROM TSIUSU U2 WHERE TO_CHAR(U2.CODUSU) = TO_CHAR(C."+M("cab","resp")+")) RESPNOME":"NULL RESP, NULL RESPNOME",
  M("cab","prazo")?"TO_CHAR(C."+M("cab","prazo")+",'YYYY-MM-DD') PRAZO":"NULL PRAZO",
  M("cab","obra")?"SUBSTR(TO_CHAR(C."+M("cab","obra")+"),1,120) OBRA":"NULL OBRA",
  col("cab","codusu","CODUSU"),
  M("cab","dhinc")?"TO_CHAR(C."+M("cab","dhinc")+",'YYYY-MM-DD HH24:MI') DHINC":"NULL DHINC",
  "PR.DESCRPROD DESCRPROD"
 ];
 var from=[T+" C","TGFPRO PR"];
 w.push("PR.CODPROD(+) = C."+M("cab","codprod"));
 if(M("cab","codemp")){sel.push("E.NOMEFANTASIA NOMEFANTASIA");from.push("TSIEMP E");w.push("E.CODEMP(+) = C."+M("cab","codemp"));}else sel.push("NULL NOMEFANTASIA");
 if(M("cab","codparc")){sel.push("P.NOMEPARC NOMEPARC");from.push("TGFPAR P");w.push("P.CODPARC(+) = C."+M("cab","codparc"));}else sel.push("NULL NOMEPARC");
 if(M("cab","codusu")){sel.push("U.NOMEUSU NOMEUSU");from.push("TSIUSU U");w.push("U.CODUSU(+) = C."+M("cab","codusu"));}else sel.push("NULL NOMEUSU");
 if(iteOk()){sel.push("(SELECT COUNT(1) FROM "+ident(C.map.ite.table)+" I WHERE I."+M("ite","op")+" = C."+fOp+") ITENS");}else sel.push("NULL ITENS");
 if(opOnly)w.push("C."+fOp+" = "+parseInt(opOnly,10));
 if(r[0])w.push("C."+fDt+" >= "+sqlDate(r[0]));
 if(r[1])w.push("C."+fDt+" < "+sqlDate(r[1])+" + 1");
 return "SELECT "+sel.join(", ")+" FROM "+from.join(", ")+(w.length?" WHERE "+w.join(" AND "):"");
}
function buildIteSQL(op){
 var T=ident(C.map.ite.table);
 var sel=[col("ite","seq","SEQ").replace("C.","I."),"I."+M("ite","codprod")+" CODPROD","PR.DESCRPROD DESCRPROD","PR.CODVOL CODVOL"];
 ["qtdunit:QTDUNIT","qtdtot:QTDTOT","vlrunit:VLRUNIT","vlrtot:VLRTOT","codlocal:CODLOCAL"].forEach(function(p){var a=p.split(":"),f=M("ite",a[0]);sel.push(f?("I."+f+" "+a[1]):("NULL "+a[1]));});
 var from=[T+" I","TGFPRO PR"], w=["PR.CODPROD(+) = I."+M("ite","codprod"),"I."+M("ite","op")+" = "+parseInt(op,10)];
 if(M("ite","codlocal")){sel.push("L.DESCRLOCAL DESCRLOCAL");from.push("TGFLOC L");w.push("L.CODLOCAL(+) = I."+M("ite","codlocal"));}else sel.push("NULL DESCRLOCAL");
 return "SELECT "+sel.join(", ")+" FROM "+from.join(", ")+" WHERE "+w.join(" AND ")+" ORDER BY "+(M("ite","seq")?"I."+M("ite","seq"):"1");
}
function loadStatusOpts(){
 var T=ident(C.map.cab.table),F=M("cab","status");if(!T||!F)return Promise.resolve([]);
 return q("SELECT O.VALOR, O.OPCAO FROM TDDOPC O, TDDCAM C WHERE O.NUCAMPO = C.NUCAMPO AND C.NOMETAB = "+sqlStr(T)+" AND C.NOMECAMPO = "+sqlStr(F)+" ORDER BY O.ORDEM")
  .catch(function(){return q("SELECT O.VALOR, O.OPCAO FROM TDDOPC O, TDDCAM C WHERE O.NUCAMPO = C.NUCAMPO AND C.NOMETAB = "+sqlStr(T)+" AND C.NOMECAMPO = "+sqlStr(F));})
  .then(function(rs){return rs.map(up).map(function(r){return {v:String(r.VALOR),l:String(r.OPCAO||r.VALOR)};});})
  .catch(function(){return [];});
}

/* ---------- dados de demonstra\u00e7\u00e3o (modo fora do Sankhya) ---------- */
var DEMO_GEST=["JULIA","JO\u00c3O","BRUNO","BIANCA","FELIPE"];
var DEMO_COLAB=["ANA SOUZA","BERNARDO LIMA","CARLA DIAS","DIEGO ROCHA","ELISA MOURA","F\u00c1BIO NUNES","GABRIELA TORRES","HEITOR MENDES","IGOR SANTANA","JULIANA COSTA","KLEBER ARAG\u00c3O","LARISSA PINTO","MARCOS VIEIRA","NAT\u00c1LIA BRITO","OT\u00c1VIO RAMOS","PAULA FREITAS","RAFAEL MOTA","SABRINA LOPES","TIAGO NERY"];
function demoData(){
 /* DADOS FICT\u00cdCIOS - apenas para demonstra\u00e7\u00e3o fora do Sankhya */
 var pas=[[9001,"QUADRO COMANDO PARTIDA DIRETA TRIF 5CV 220V"],[9002,"QUADRO COMANDO ESTRELA-TRI\u00c2NGULO 20CV 380V"],[9003,"QUADRO BOMBAS DUPLO ALTERNADO 2X3CV 220V"],[9004,"QUADRO SOFT-STARTER 15CV 380V"],[9005,"QUADRO INVERSOR DE FREQU\u00caNCIA 2CV 220V"],[9006,"QUADRO DISTRIBUI\u00c7\u00c3O 12 CIRCUITOS"],[9007,"PAINEL AUTOMA\u00c7\u00c3O CLP 24VCC"],[9008,"KIT PROTE\u00c7\u00c3O MOTOR 4-6A"],[9009,"QUADRO RECALQUE SIMPLES 7,5CV"],[9010,"QUADRO ILUMINA\u00c7\u00c3O C/ TEMPORIZADOR"]];
 var parcs=[[1001,"ALFA CONSTRU\u00c7\u00d5ES LTDA"],[1002,"BETA ENGENHARIA"],[1003,"GAMA INDUSTRIAL S.A."],[1004,"DELTA SANEAMENTO"],[1005,"\u00d4MEGA EMPREENDIMENTOS"],[1006,"CLIENTE EXEMPLO ME"]];
 var resps=DEMO_COLAB;
 var obras=["RESIDENCIAL JARDIM DAS FLORES","GALP\u00c3O LOG\u00cdSTICO NORTE","ESTA\u00c7\u00c3O ELEVAT\u00d3RIA 03","HOSPITAL MODELO - BLOCO B","SHOPPING CENTRO SUL","ETA VILA NOVA"];
 var usu=[[501,"USUARIO DEMO 1"],[502,"USUARIO DEMO 2"],[503,"USUARIO DEMO 3"]];
 var st=[["P","PLANEJAMENTO"],["A","AGUARDANDO MATERIAL"],["M","EM MONTAGEM"],["T","TESTE / INSPE\u00c7\u00c3O"],["C","CONCLU\u00cdDA"],["X","CANCELADA"]];
 var rows=[],seed=7;function rnd(){seed=(seed*9301+49297)%233280;return seed/233280;}
 function pick(a){return a[Math.floor(rnd()*a.length)];}
 var t=today0();
 for(var i=0;i<168;i++){
  var age=Math.floor(Math.pow(rnd(),1.7)*420), d=new Date(t);d.setDate(d.getDate()-age);
  var s; var r=rnd(); if(age>75) s=r<.92?"C":"X"; else if(age>40) s=r<.5?"C":(r<.65?"M":(r<.8?"A":(r<.9?"T":"P"))); else s=r<.25?"P":(r<.45?"A":(r<.7?"M":(r<.82?"T":(r<.97?"C":"X"))));
  var pa=pick(pas),pc=pick(parcs),u=pick(usu),rp=pick(resps),ob=rnd()<.88?pick(obras):null;
  var custo=Math.round((150+rnd()*rnd()*9000)*100)/100,nu=900000+i*7;
  rows.push({OP:5000+(168-i)*3,STATUS:s,DATA:iso(d),CODEMP:1,NOMEFANTASIA:"EMPRESA DEMO",CODPARC:pc[0],NOMEPARC:pc[1],CODPROD:pa[0],DESCRPROD:pa[1],QTD:rnd()<.85?1:Math.ceil(rnd()*4),
   OBS:[rnd()<.7?"PEDIDO DEMO "+(100+i):"",ob&&rnd()<.5?"OBRA: "+ob:""].filter(Boolean).join(" // "),RESPNOME:rnd()<.1?null:rp,OBRA:ob,
   CUSTO:custo,VLRSERV:rnd()<.4?Math.round(custo*.35):null,NUORC:nu,NUSOL:nu+2,NUOS:7000+i,NUNFMP:/[MTC]/.test(s)?nu+3:null,NUNFPA:s==="C"?nu+4:null,
   CODUSU:u[0],NOMEUSU:u[1],DHINC:iso(d)+" "+("0"+(8+Math.floor(rnd()*9))).slice(-2)+":"+("0"+Math.floor(rnd()*60)).slice(-2),ITENS:2+Math.floor(rnd()*12)});
 }
 var notas={},td=iso(t);
 rows.forEach(function(r,ix){var cur=r.DHINC.slice(0,10),gaps={NUORC:[0,3],NUSOL:[1,6],NUNFMP:[2,18],NUNFPA:[3,25]};
  ["NUORC","NUSOL","NUNFMP","NUNFPA"].forEach(function(k,i){if(!r[k])return;var g=gaps[k],dd=pD(cur);dd.setDate(dd.getDate()+g[0]+Math.floor(rnd()*(g[1]-g[0]+1)));var s2=iso(dd);if(s2>td)s2=td;cur=s2;
   notas[String(r[k])]={NUNOTA:r[k],NUMNOTA:i===0?0:60000+ix*4+i,CODTIPOPER:TOPDEMO[k][0],DESCROPER:TOPDEMO[k][1],DTNEG:s2,STATUSNOTA:"L"};});});
 var nh=0;rows.forEach(function(r){if(nh<4&&/[AMT]/.test(r.STATUS)&&r.DATA>iso(new Date(t.getTime()-20*864e5))){r.PRAZO=td;nh++;}});
 var os={},osSit={A:"ABERTA",E:"EM EXECU\u00c7\u00c3O",F:"FECHADA"};
 rows.forEach(function(r){if(!r.NUOS)return;var n=notas[String(r.NUNFMP)]||notas[String(r.NUSOL)],base=n?n.DTNEG:r.DATA,d0=pD(base);d0.setDate(d0.getDate()+1+Math.floor(rnd()*4));var ab=iso(d0);if(ab>td)ab=td;
  var sit=r.STATUS==="C"?"F":(/[MT]/.test(r.STATUS)?"E":"A"),pv=pD(ab);pv.setDate(pv.getDate()+10+Math.floor(rnd()*20));
  var fe=null;if(sit==="F"){var f=pD((notas[String(r.NUNFPA)]||{}).DTNEG||ab);f.setDate(f.getDate()+1+Math.floor(rnd()*5));fe=iso(f);if(fe>td)fe=td;}
  if(r.STATUS==="P"&&rnd()<.6)return;
  os[String(r.NUOS)]={NUMOS:r.NUOS,SIT:sit,DTABER:ab,DTPREV:iso(pv),DTFECH:fe,RESPNOME:rnd()<.5?r.RESPNOME:resps[Math.floor(rnd()*resps.length)]};});
 return {rows:rows,opts:st.map(function(x){return {v:x[0],l:x[1]};}),notas:notas,os:os,osSit:osSit};
}
function demoItems(r){
 var base=[[8001,"CONTATOR TRIPOLAR 12A 220VCA"],[8002,"DISJUNTOR MOTOR 4-6,3A"],[8003,"REL\u00c9 T\u00c9RMICO 6-10A"],[8004,"CAIXA MET\u00c1LICA 400X300X200 IP65"],[8005,"BOTOEIRA LIGA/DESLIGA 22MM"],[8006,"SINALEIRO LED 22MM 220V"],[8007,"BORNE PASSANTE 4MM2"],[8008,"TRILHO DIN 35MM"],[8009,"CABO FLEX\u00cdVEL 2,5MM2"],[8010,"CANALETA 30X50"],[8011,"FONTE 24VCC 2,5A"],[8012,"CHAVE SELETORA 3 POSI\u00c7\u00d5ES"]];
 var n=r.ITENS||5,out=[];
 for(var i=0;i<n;i++){var b=base[(i*5+r.OP)%base.length],qu=(i%4===0)?2:1,vu=Math.round((8+((r.OP*(i+3))%180))*100)/100;out.push({SEQ:i+1,CODPROD:b[0],DESCRPROD:b[1],CODVOL:i%6===5?"M":"PC",QTDUNIT:qu,QTDTOT:qu*num(r.QTD||1),VLRUNIT:vu,VLRTOT:vu*qu*num(r.QTD||1),CODLOCAL:100,DESCRLOCAL:"ALMOXARIFADO DEMO"});}
 return out;
}

/* ---------- status ---------- */
function syncStatuses(){
 var known=C.statuses, i=0, seen={};
 S.opts.forEach(function(o){seen[o.v]=1;if(!known[o.v]){known[o.v]={label:o.l,color:guessColor(o.l,i),order:100+i,hidden:false,final:isFinalGuess(o.l)};}else if(!known[o.v].label)known[o.v].label=o.l;i++;});
 S.rows.forEach(function(r){var v=r.STATUS==null?"":String(r.STATUS);if(!seen[v]){seen[v]=1;S.opts.push({v:v,l:v||"(sem status)"});if(!known[v])known[v]={label:v||"(sem status)",color:guessColor(v,i),order:100+i,hidden:false,final:isFinalGuess(v)};i++;}});
}
function stList(){return Object.keys(C.statuses).filter(function(k){return S.opts.some(function(o){return o.v===k;});}).sort(function(a,b){return (C.statuses[a].order||0)-(C.statuses[b].order||0);});}
function stI(v){return C.statuses[v==null?"":String(v)]||{label:String(v),color:"#7a726a"};}
function $$(){return C.perfil!=="operador"&&!S.cm;}
var SIT={info:["Informativo","#A39A90"],and:["Em andamento","#F57F26"],aten:["Aten\u00e7\u00e3o","#E6B800"],crit:["Cr\u00edtico","#DD0021"],ok:["Conclu\u00eddo","#16A34A"]};
function sitOP(r){if(isFinal(r))return /cancel/.test(norm(stI(r.STATUS).label))?"info":"ok";var a=ageCls(r);return a==="c"?"crit":(a==="w"?"aten":"and");}
function isFinal(r){return !!stI(r.STATUS).final;}
function ageCls(r){if(isFinal(r))return "";var a=r._age;return a>=C.critDays?"c":(a>=C.warnDays?"w":"");}

/* ---------- carga ---------- */
function load(){
 if(S.loading)return;S.loading=true;loadBar(10);
 var p;
 if(!HAS_SNK){S.demo=true;var d=demoData();var r=periodRange();d.rows=d.rows.filter(function(x){return (!r[0]||x.DATA>=r[0])&&(!r[1]||x.DATA<=r[1]);});p=Promise.resolve(d);}
 else if(!mapOk()){S.loading=false;loadBar(100);render();openCfg("dados");return;}
 else p=loadStatusOpts().then(function(opts){return qAll(buildCabSQL(),"1 DESC").then(function(rows){return {rows:rows,opts:opts};});});
 p.then(function(d){
  S.rows=d.rows.map(prepRow);regLoad();S.rows=S.rows.concat(localRows());sitSeedDemo();
  if(d.notas){S.notas=d.notas;S.notasOk=true;}
  if(d.os){S.os=d.os;S.osSit=d.osSit||{};S.osOk=true;}
  S.opts=d.opts||[];syncStatuses();saveCfg();S.last=new Date();loadBar(100);S.loading=false;render();
  S.tm=tempoMedio(S.rows);
  loadNotasBatch(S.rows).then(function(){return loadOSBatch(S.rows);}).then(function(){S.tm=tempoMedio(S.rows);render();});
 }).catch(function(e){S.loading=false;loadBar(100);console.error(e);toast("Erro ao consultar: "+(e.message||e));render(e);});
}
function schedule(){clearInterval(S.timer);if(C.refreshSec>0)S.timer=setInterval(function(){if(!document.hidden&&!$("dr").classList.contains("on"))load();},C.refreshSec*1000);
 clearInterval(S.tvTimer);if(C.tvRotate>0&&document.documentElement.classList.contains("tv"))S.tvTimer=setInterval(function(){var v=["andamento","kanban","painel"];C.view=v[(v.indexOf(C.view)+1)%v.length];render();},C.tvRotate*1000);}

/* ---------- filtro ---------- */
function filtered(){
 var qq=norm(S.q),act=Object.keys(S.fSt).filter(function(k){return S.fSt[k];});
 return S.rows.filter(function(r){
  if(act.length&&act.indexOf(String(r.STATUS==null?"":r.STATUS))<0)return false;
  if(S.fEmp&&String(r.CODEMP)!==S.fEmp)return false;
  if(S.onlyLate&&ageCls(r)==="")return false;
  if(S.fx==="hoje"&&!(!isFinal(r)&&prazoOP(r).rest===0))return false;
  if(S.fx==="semresp"&&(isFinal(r)||r._resp))return false;
  if((S.fx==="noprazo"||S.fx==="risco"||S.fx==="atras")&&(isFinal(r)||sitPrazo(r).k!==S.fx))return false;
  if(S.fx==="done"&&sitPrazo(r).k!=="ok")return false;
  if(qq){var ws=qq.split(" ");for(var i=0;i<ws.length;i++)if(r._s.indexOf(ws[i])<0)return false;}
  return true;});
}

/* ---------- render: topo ---------- */
function applyTheme(){
 var de=document.documentElement,th=C.theme;if(th==="auto")th=window.matchMedia&&matchMedia("(prefers-color-scheme: light)").matches?"light":"dark";
 de.setAttribute("data-theme",th);de.setAttribute("data-dens",C.dens);de.setAttribute("data-pf",C.perfil);de.setAttribute("data-fit",C.fit?"1":"0");de.style.setProperty("--acc",C.accent);de.style.setProperty("--acc2",C.accent+"26");de.style.setProperty("--fs",C.fs);de.style.setProperty("--cw",C.colW+"px");}
function renderTop(){
 var dark=document.documentElement.getAttribute("data-theme")==="dark";
 $("syn").innerHTML='<svg class="syn-m" viewBox="4 4 40 40" aria-hidden="true"><rect x="4" y="4" width="40" height="40" rx="10" fill="#1F1F22"/><path d="M33 14 H21 a5 5 0 0 0 0 10 h6 a5 5 0 0 1 0 10 H15" fill="none" stroke="#F57F26" stroke-width="3.6" stroke-linecap="round"/><circle cx="33" cy="14" r="3" fill="#FFF200"/><circle cx="15" cy="34" r="3" fill="#FFF200"/></svg><span class="syn-t"><b>Syn</b><i>tech</i></span>';
 $("brand").innerHTML='<img class="logo" src="'+h(C.logo||(dark?LOGO_PADRAO:LOGO_CLARO))+'" alt="TW Automa\u00e7\u00e3o - Manuten\u00e7\u00e3o e Automa\u00e7\u00e3o Industrial">';
 var V=[["painel","Vis\u00e3o geral","panel"],["andamento","Andamento","grid"],["kanban","Kanban","kanban"],["calendario","Calend\u00e1rio","cal"],["maquinas","M\u00e1quinas","box"],["grade","Grade","grid"]];
 $("views").innerHTML=V.map(function(v,i){return '<button data-v="'+v[0]+'" class="'+(C.view===v[0]?"on":"")+'" title="'+v[1]+' ('+(i+1)+')">'+ic(v[2])+v[1]+'</button>';}).join("");
 $("bNova").style.display=(S.gestor&&!S.cm)?"":"none";$("bCm").innerHTML=S.gestor?avHTML(S.gestor,"xs")+"<span>Sair</span>":(S.cm&&S.cmWho?avHTML(S.cmWho,"xs")+"<span>Sair</span>":ic("user")+"<span>Tela inicial</span>");$("bCm").style.display=(S.cm&&!S.cmWho)?"none":"";$("bCfg").style.display=podeConfigurar()&&!(S.cm&&S.cmWho)?"":"none";$("bRef").innerHTML=ic("ref");$("bTv").innerHTML=document.documentElement.classList.contains("tv")?ic("x")+"<span>Sair</span>":ic("tv")+"<span>Tela cheia</span>";$("bCfg").innerHTML=ic("cfg")+"<span>Personalizar</span>";
 $("upd").textContent=S.last?"Atualizado "+S.last.toLocaleTimeString("pt-BR",{hour:"2-digit",minute:"2-digit"}):"Carregando...";
}
function renderFilters(){
 var P=[["30","30 dias"],["90","90 dias"],["180","6 meses"],["365","12 meses"],["ano","Este ano"],["all","Tudo"],["custom","Personalizado"]];
 var cnt={};S.rows.forEach(function(r){var k=String(r.STATUS==null?"":r.STATUS);cnt[k]=(cnt[k]||0)+1;});
 var emps={};S.rows.forEach(function(r){if(r.CODEMP!=null)emps[r.CODEMP]=r.NOMEFANTASIA||r.CODEMP;});
 var html='<div class="srch">'+ic("srch")+'<input id="fq" placeholder="Buscar ordem, produto ou cliente  ( / )" value="'+h(S.q)+'"></div>'+
 '<select class="sel" id="fper" title="Per\u00edodo (Data da Ordem de Produ\u00e7\u00e3o)">'+P.map(function(p){return '<option value="'+p[0]+'"'+(C.period===p[0]?" selected":"")+'>'+p[1]+'</option>';}).join("")+'</select>'+
 (C.period==="custom"?'<input type="date" class="sel" id="fdi" value="'+h(C.dIni)+'"><input type="date" class="sel" id="fdf" value="'+h(C.dFim)+'">':"")+
 (Object.keys(emps).length>1?'<select class="sel" id="femp"><option value="">Todas as empresas</option>'+Object.keys(emps).map(function(k){return '<option value="'+h(k)+'"'+(S.fEmp===k?" selected":"")+'>'+h(k+" - "+emps[k])+'</option>';}).join("")+'</select>':"")+
 '';$("tbf").innerHTML=html;html='<div class="chips">'+stList().map(function(k){var s=C.statuses[k];return '<span class="chip'+(S.fSt[k]?" on":"")+'" data-st="'+h(k)+'" style="--sc:'+s.color+'"><i style="background:'+s.color+'"></i>'+h(s.label)+' <b>'+(cnt[k]||0)+'</b></span>';}).join("")+'</div>'+
 '<button class="ib cyc'+(S.cycle?" on":"")+'" id="bCyc" title="Alterna automaticamente entre as etapas (a cada '+C.cycleSec+' s)">'+(S.cycle?'Pausar altern\u00e2ncia':'Alternar etapas')+'</button>'+
 '<label class="tg"><input type="checkbox" id="flate"'+(S.onlyLate?" checked":"")+'> S\u00f3 atrasadas</label>'+
 '';
 $("fbar").innerHTML=html;
}
function renderKpis(rows){
 var ab=rows.filter(function(r){return !isFinal(r);}),late=ab.filter(function(r){return ageCls(r)!=="";}),crit=ab.filter(function(r){return ageCls(r)==="c";});
 var concl=rows.filter(function(r){return isFinal(r)&&!/cancel/.test(norm(stI(r.STATUS).label));});
 var custo=rows.reduce(function(a,r){return a+num(r.CUSTO);},0),cAb=ab.reduce(function(a,r){return a+num(r.CUSTO);},0);
 var idade=ab.length?ab.reduce(function(a,r){return a+r._age;},0)/ab.length:0;
 var K={
  hoje:(function(){var n=rows.filter(function(r){return !isFinal(r)&&prazoOP(r).rest===0;}).length;return ["Para hoje",fN(n),"prazo vence hoje",n?"aten":"info","hoje"];})(),
  semresp:(function(){var n=rows.filter(function(r){return !isFinal(r)&&!r._resp;}).length;return ["Sem respons\u00e1vel",fN(n),"aguardando planejamento",n?"aten":"ok","semresp"];})(),
  total:['Ordens de Produ\u00e7\u00e3o no filtro',fN(rows.length),"per\u00edodo selecionado","info",""],
  abertas:["Em aberto",fN(ab.length),$$()?fRk(cAb)+" em custo":"aguardando conclus\u00e3o","and","open"],
  atras:["Atrasadas",fN(late.length),"\u2265 "+C.warnDays+" dias","aten","late"],
  crit:["Cr\u00edticas",fN(crit.length),"\u2265 "+C.critDays+" dias","crit","crit"],
  custo:$$()&&["Custo total",fRk(custo),fN(rows.length)+' Ordens de Produ\u00e7\u00e3o',"info",""],
  concl:["Conclu\u00eddas",fN(concl.length),rows.length?fN(concl.length*100/rows.length,0)+"% do total":"-","ok","done"],
  ticket:$$()&&['Custo m\u00e9dio/Ordem de Produ\u00e7\u00e3o',fRk(rows.length?custo/rows.length:0),"m\u00e9dia do filtro","info",""],
  os:S.osOk&&(function(){var ab=0,at=0;rows.forEach(function(r){var o=osOf(r.NUOS);if(o&&!osFechada(o)){ab++;if(o.DTPREV&&o.DTPREV<iso(today0()))at++;}});return ['Ordens de Servi\u00e7o em aberto',fN(ab),at?at+" com previs\u00e3o vencida":"nenhuma vencida",at?"aten":"and",""];})(),
  idade:["Idade m\u00e9dia aberta",fN(idade,0)+" d",'desde a data da Ordem de Produ\u00e7\u00e3o',idade>=C.critDays?"crit":(idade>=C.warnDays?"aten":"ok"),""]
 };
 $("kpis").innerHTML=Object.keys(K).filter(function(k){return C.kpis[k]&&K[k];}).map(function(k){var x=K[k];return '<div class="kpi'+(x[4]?" ck":"")+'" data-k="'+x[4]+'" title="'+SIT[x[3]][0]+'" style="--kc:'+SIT[x[3]][1]+'"><div class="l"><i class="kd"></i>'+x[0]+'</div><div class="v">'+x[1]+'</div><div class="s">'+x[2]+'</div></div>';}).join("")+'<div class="leg">'+["and","aten","crit","ok","info"].map(function(k){return '<span><i style="background:'+SIT[k][1]+'"></i>'+SIT[k][0]+'</span>';}).join("")+'</div>';
 $("kpis").style.display=Object.keys(C.kpis).some(function(k){return C.kpis[k];})?"":"none";
}

/* ---------- views ---------- */
function cardHTML(r){
 var s=stI(r.STATUS),f=C.cardFields,a=ageCls(r),m=[];
 if(f.parc&&r.NOMEPARC)m.push('<span title="Parceiro">'+h(r.NOMEPARC)+'</span>');
 if(f.data)m.push('<span title="Data da Ordem de Produ\u00e7\u00e3o">'+fD(r.DATA)+'</span>');
 if(f.qtd)m.push('<span title="Quantidade">'+fN(r.QTD)+' un</span>');
 if(f.custo&&$$()&&r.CUSTO!=null)m.push('<span title="Custo total">'+fR(r.CUSTO)+'</span>');
 if(f.emp&&r.NOMEFANTASIA)m.push('<span>'+h(r.NOMEFANTASIA)+'</span>');
 if(f.usu&&r.NOMEUSU)m.push('<span title="Usu\u00e1rio inclus\u00e3o">'+h(r.NOMEUSU)+'</span>');
 if(f.orc&&r.NUORC)m.push('<span title="N\u00famero do Or\u00e7amento">Or\u00e7. '+h(r.NUORC)+'</span>');
 var si=SIT[sitOP(r)];return '<div class="card" data-op="'+h(r.OP)+'" data-sit="'+sitOP(r)+'" title="Situa\u00e7\u00e3o: '+si[0]+'" style="--sc:'+s.color+';--kc:'+si[1]+'"><div class="r1"><span class="op">Ordem de Produ\u00e7\u00e3o '+h(r.OP)+'</span><span class="age '+a+'" title="Dias desde a data da Ordem de Produ\u00e7\u00e3o">'+(isFinal(r)?fD(r.DATA):r._age+" d")+'</span></div>'+
  (f.pa?'<div class="pa"><small>'+h(r.CODPROD)+' \u00b7 </small>'+h(r.DESCRPROD||"")+'</div>':"")+
  ((f.resp||f.obra||f.prazo)?'<div class="ro">'+(f.resp?'<div title="'+(r._respObs?"Extra\u00eddo da observa\u00e7\u00e3o":"Respons\u00e1vel atual")+'"><small>Respons\u00e1vel</small><b>'+(r._resp?h(r._resp):'<span class="nd">n\u00e3o definido</span>')+'</b></div>':'')+(f.prazo?'<div class="ro-pz"><small>Prazo estimado</small>'+prazoHTML(r)+'</div>':'')+(f.obra?'<div title="'+(r._obraObs?"Extra\u00eddo da observa\u00e7\u00e3o":"Obra")+'"><small>Obra</small><b>'+(r._obra?h(r._obra):'<span class="nd">n\u00e3o informada</span>')+'</b></div>':'')+'</div>':"")+
  '<div class="meta">'+m.join(" ")+'</div>'+(f.fluxo?miniFluxo(r):"")+(f.obs&&r.OBS?'<div class="obs" title="'+h(r.OBS)+'">'+h(r.OBS)+'</div>':"")+'</div>';
}
var STEPSHORT={EXEC:"Em execu\u00e7\u00e3o",FIM:"Pronto",OP:"Abertura",NUORC:"Or\u00e7amento",NUSOL:"Solicita\u00e7\u00e3o de material",NUNFMP:"Nota de mat\u00e9ria-prima",NUNFPA:"Nota de produto acabado",NUOS:"Ordem de servi\u00e7o"};
function pipeHTML(r,compact){
 var st=fluxoSteps(r),fin=isFinal(r),prox=fin?null:st.filter(function(x){return !x.ok;})[0],wc=waitCls(st.wait);
 return '<div class="pp'+(compact?" sm":"")+(fin?(sitOP(r)==="info"?" cx":" fin"):"")+'">'+st.map(function(x,i){
  var cls=x.ok?"ok":(x===prox?"nx "+(wc||"a"):"");
  var sub=x.ok?(x.osx&&x.o?h(osLabel(x.o)):(x.dt?fD(x.dt).slice(0,5):"")):(x===prox&&st.wait!=null?"h\u00e1 "+fDurC(st.wait):"");
  var con=i?'<i class="pc'+(x.ok?" ok":"")+'">'+(!compact&&x.ok&&x.dur!=null&&x.dur>0?'<em>+'+x.dur+'d</em>':'')+'</i>':'';
  return con+'<span class="pn '+cls+'" title="'+h(x.t)+(x.dt?" \u00b7 "+fD(x.dt):"")+(x.dur!=null?" (+"+fDur(x.dur)+")":"")+'"><b></b>'+(compact?'':'<small>'+STEPSHORT[x.k]+'</small><u>'+sub+'</u>')+'</span>';}).join("")+'</div>';
}
function miniFluxo(r){var st=fluxoSteps(r),fin=isFinal(r),pr=fin?null:st.filter(function(x){return !x.ok;})[0];
 return '<div class="mf" title="'+h(st.map(function(x){return (x.ok?"[x] ":"[ ] ")+x.t+(x.dur!=null?" (+"+fDur(x.dur)+")":"");}).join("\n"))+'">'+pipeHTML(r,true)+'<span></span>'+(fin?'<b class="mf-w">'+(sitOP(r)==="info"?"Cancelada":"Conclu\u00edda")+'</b>':(pr?'<b class="mf-w age '+waitCls(st.wait)+'">'+h(STEPSHORT[pr.k])+(st.wait!=null?' \u00b7 '+fDurC(st.wait):'')+'</b>':''))+'</div>';}
/* ---------- altern\u00e2ncia autom\u00e1tica entre etapas ---------- */
function cycleList(){return stList().filter(function(k){var s=C.statuses[k];return !s.hidden&&(C.cycleFinals||!s.final);});}
function cycleStep(){var L=cycleList();if(!L.length){stopCycle();return;}
 var cur=Object.keys(S.fSt).filter(function(k){return S.fSt[k];}),i=cur.length===1?L.indexOf(cur[0]):-1;
 S.fSt={};S.fSt[L[(i+1)%L.length]]=true;if(C.view==="painel"||C.view==="grade")C.view="andamento";render();}
function startCycle(){S.cycle=true;clearInterval(S.cyTimer);cycleStep();S.cyTimer=setInterval(cycleStep,Math.max(5,C.cycleSec)*1000);toast("Alternando etapas a cada "+C.cycleSec+" s");}
function stopCycle(){S.cycle=false;clearInterval(S.cyTimer);S.fSt={};}
function vFocus(k,list){
 var s=C.statuses[k],L=cycleList(),pos=L.indexOf(k);
 list=list.slice().sort(function(a,b){return s.final?(b.DATA>a.DATA?1:-1):(b._age-a._age);});
 var late=list.filter(function(r){return ageCls(r)!=="";}).length,crit=list.filter(function(r){return ageCls(r)==="c";}).length;
 var avg=list.length?list.reduce(function(a,r){return a+r._age;},0)/list.length:0;
 return '<div class="fo" style="--sc:'+s.color+'"><div class="fo-h"><span class="fo-dot"></span><div><div class="fo-l">Etapa'+(S.cycle&&pos>=0?' '+(pos+1)+' de '+L.length:'')+'</div><div class="fo-t">'+h(s.label)+'</div></div>'+
  '<div class="fo-k"><b>'+list.length+'</b><span>Ordens de Produ\u00e7\u00e3o</span></div>'+(s.final?'':'<div class="fo-k"><b>'+fN(avg)+' d</b><span>idade m\u00e9dia</span></div><div class="fo-k w"><b>'+late+'</b><span>atrasadas</span></div><div class="fo-k c"><b>'+crit+'</b><span>cr\u00edticas</span></div>')+
  ($$()?'<div class="fo-k"><b>'+fRk(list.reduce(function(a,r){return a+num(r.CUSTO);},0))+'</b><span>custo</span></div>':'')+
  (S.cycle?'<div class="fo-nx">'+L.map(function(x){return '<i class="'+(x===k?"on":"")+'" style="background:'+C.statuses[x].color+'" title="'+h(C.statuses[x].label)+'"></i>';}).join("")+'</div>':'')+'</div>'+
  (S.cycle?'<div class="cy-bar"><i style="animation-duration:'+Math.max(5,C.cycleSec)+'s"></i></div>':'')+
  '<div class="fo-g">'+(list.length?list.slice(0,C.kanbanLimit*2).map(cardHTML).join(""):'<div class="empty"><h3>Nenhuma Ordem de Produ\u00e7\u00e3o nesta etapa</h3></div>')+'</div></div>';
}
function planHTML(r){
 var st=fluxoSteps(r),p=prazoOP(r),fin=isFinal(r),ini=st.filter(function(x){return x.k!=="OP"&&x.ok&&x.dt;})[0],fim=fin?st.last:null;
 var atr="";if(p.dt&&((fin&&fim&&fim>p.dt)||(!fin&&p.rest<0)))atr='<div class="pl-atr">'+ic("alert")+'<span><b>Atividade atrasou.</b> Previs\u00e3o era iniciar em '+fD(r.DATA)+' e terminar em '+fD(p.dt)+(fin&&fim?'; terminou em '+fD(fim)+' ('+fDurC(dDiff(p.dt,fim))+' depois)':'; est\u00e1 '+fDurC(-p.rest)+' al\u00e9m do prazo')+'.</span></div>';
 function cel(l,v,sub){return '<div><small>'+l+'</small><b>'+(v||'<span class="nd">\u2014</span>')+'</b>'+(sub?'<em>'+sub+'</em>':'')+'</div>';}
 return '<div class="sec">Planejado x realizado</div><div class="pl"><div class="pl-c"><div class="pl-h">Como foi planejado</div>'+cel("In\u00edcio",fD(r.DATA))+cel("Fim",p.dt?fD(p.dt):"",p.src&&!fin?p.src:"")+'</div>'+
  '<div class="pl-c"><div class="pl-h">Como foi realizado</div>'+cel("In\u00edcio",ini?fD(ini.dt):"",ini?STEPSHORT[ini.k]:"ainda n\u00e3o iniciada")+cel("Fim",fim?fD(fim):"",fin?"":"em andamento")+'</div></div>'+atr+
  '<div class="w4"><div><small>O qu\u00ea</small><b>'+h(r.DESCRPROD||"")+'</b><em>'+fN(r.QTD||1)+' un \u00b7 produto acabado '+h(r.CODPROD)+'</em></div><div><small>Onde</small><b>'+(r._obra?h(r._obra):'<span class="nd">obra n\u00e3o informada</span>')+'</b><em>'+h(r.NOMEPARC||"")+'</em></div><div><small>Quem</small><b>'+(r._resp?h(r._resp):'<span class="nd">sem respons\u00e1vel</span>')+'</b><em>'+(osOf(r.NUOS)&&(osOf(r.NUOS).RESPNOME)?"OS: "+h(osOf(r.NUOS).RESPNOME):"")+'</em></div><div><small>Quando</small><b>'+(p.dt?fD(p.dt):"\u2014")+'</b><em>'+(p.fim?"":p.txt)+'</em></div></div>';
}
/* ---------- calend\u00e1rio (por prazo da OP e previs\u00e3o da OS) ---------- */
function vCalendario(rows){
 var t=today0(),m=S.calM||new Date(t.getFullYear(),t.getMonth(),1),y=m.getFullYear(),mo=m.getMonth();
 var first=new Date(y,mo,1),start=new Date(first);start.setDate(1-first.getDay());
 var ev={};function add(d,o){if(!d)return;(ev[d]=ev[d]||[]).push(o);}
 rows.forEach(function(r){if(isFinal(r))return;var p=prazoOP(r);add(p.dt,{op:r.OP,t:"Produ\u00e7\u00e3o "+r.OP,s:h(r.DESCRPROD||""),k:sitOP(r),w:r._resp});
  var o=osOf(r.NUOS);if(o&&!osFechada(o)&&o.DTPREV)add(o.DTPREV,{op:r.OP,t:"Servi\u00e7o "+o.NUMOS,s:h(r.DESCRPROD||""),k:o.DTPREV<iso(t)?"crit":"and",w:o.RESPNOME,os:1});});
 var hd=["Dom","Seg","Ter","Qua","Qui","Sex","S\u00e1b"],cells="",hoje=iso(t);
 for(var i=0;i<42;i++){var d=new Date(start);d.setDate(start.getDate()+i);var k=iso(d),L=ev[k]||[];
  cells+='<div class="cl-d'+(d.getMonth()!==mo?" out":"")+(k===hoje?" hj":"")+'"><span class="cl-n">'+d.getDate()+'</span>'+L.slice(0,4).map(function(e){return '<div class="cl-e" data-op="'+h(e.op)+'" style="--kc:'+SIT[e.k][1]+'" title="'+e.t+' \u00b7 '+e.s+(e.w?" \u00b7 "+h(e.w):"")+'"><b>'+e.t+'</b> '+e.s+'</div>';}).join("")+(L.length>4?'<div class="cl-more">+'+(L.length-4)+' mais</div>':'')+'</div>';}
 var nome=first.toLocaleDateString("pt-BR",{month:"long",year:"numeric"});
 return '<div class="cl"><div class="cl-bar"><button class="ib" data-cal="-1">\u2039</button><button class="ib" data-cal="0">Hoje</button><button class="ib" data-cal="1">\u203a</button><h3>'+h(nome.charAt(0).toUpperCase()+nome.slice(1))+'</h3><div class="sp"></div><span class="cl-lg">Prazo das Ordens de Produ\u00e7\u00e3o e previs\u00e3o das Ordens de Servi\u00e7o em aberto</span></div>'+
  '<div class="cl-g">'+hd.map(function(x){return '<div class="cl-h">'+x+'</div>';}).join("")+cells+'</div></div>';
}
function riskScore(r){if(isFinal(r))return -1;var st=fluxoSteps(r),w=st.wait||0,p=prazoOP(r);return (p.rest<0?100000:0)+w*10+(p.rest<0?-p.rest:0);}
function vAndamento(rows){
 if(!rows.length)return emptyHTML();
 var act=Object.keys(S.fSt).filter(function(k){return S.fSt[k];}),head=act.length===1?focusHead(act[0],rows):"";
 var sr=rows.slice(),srt=S.andSort;
 if(srt==="risco")sr.sort(function(a,b){return riskScore(b)-riskScore(a);});
 else if(srt==="prazo")sr.sort(function(a,b){var x=prazoOP(a),y=prazoOP(b);if(x.fim!==y.fim)return x.fim?1:-1;return (x.dt>y.dt?1:-1);});
 else sr.sort(function(a,b){return b.OP-a.OP;});
 var abertas=rows.filter(function(r){return !isFinal(r);}).length;
 var nsel=Object.keys(S.sel).filter(function(k){return S.sel[k];}).length;
 var bulk=nsel?'<div class="an-bulk"><b>'+nsel+' selecionada'+(nsel>1?"s":"")+'</b><span>Atribuir a</span><select id="bulkWho">'+equipeOpts("")+'</select><button class="ib pri" id="bulkGo">Atribuir</button><button class="ib" id="bulkClr">Limpar sele\u00e7\u00e3o</button></div>':'';
 var semr=S.rows.filter(function(r){return !isFinal(r)&&!r._resp;}).length;
 var mbl=REG?REG.maq.filter(function(m){return maqBloq(m.tag);}):[];
 var avMq=mbl.length?'<div class="an-av mqa">'+ic("alert")+'<span><b>'+mbl.length+' m\u00e1quina'+(mbl.length>1?"s":"")+' sem condi\u00e7\u00f5es de uso</b>: '+mbl.map(function(m){return h(m.tag+" "+m.nome);}).join(", ")+'</span><button class="ib" data-v="maquinas">Ver m\u00e1quinas</button></div>':'';
 var aviso=S.fx?'<div class="an-fx">Filtro: <b>'+({hoje:"prazo vence hoje",semresp:"sem respons\u00e1vel",noprazo:"no prazo",risco:"vencem em at\u00e9 3 dias",atras:"atrasadas",done:"conclu\u00eddas"}[S.fx]||S.fx)+'</b><button class="ib" id="fxClr">Remover filtro</button></div>':(semr?'<div class="an-av">'+ic("alert")+'<span>Voc\u00ea tem <b>'+semr+(semr>1?' Ordens':' Ordem')+' de Produ\u00e7\u00e3o sem respons\u00e1vel</b> aguardando planejamento.</span><button class="ib" id="fxSem">Planejar agora</button></div>':'');
 return '<div class="an">'+head+avMq+aviso+bulk+'<div class="an-bar"><b>'+fN(rows.length)+' Ordens de Produ\u00e7\u00e3o</b><span>'+fN(abertas)+' em andamento</span><div class="sp"></div><label>Ordenar</label><div class="seg" data-and>'+[["risco","Mais cr\u00edticas"],["prazo","Prazo"],["op","N\u00famero"]].map(function(o){return '<button data-as="'+o[0]+'" class="'+(srt===o[0]?"on":"")+'">'+o[1]+'</button>';}).join("")+'</div></div>'+
  '<div class="an-h"><span><input type="checkbox" class="an-all" title="Selecionar vis\u00edveis"></span><span>Ordem de Produ\u00e7\u00e3o / produto</span><span>Etapa e respons\u00e1vel</span><span>Andamento dos processos</span><span>Prazo</span></div>'+
  '<div class="an-l">'+sr.slice(0,S.andLim).map(function(r){var s=stI(r.STATUS),p=prazoOP(r),si=sitOP(r);
   return '<div class="an-r'+(S.sel[r.OP]?" sel":"")+'" data-op="'+h(r.OP)+'" style="--kc:'+SIT[si][1]+'"><span class="an-ck" title="Selecionar"><input type="checkbox" data-ck="'+h(r.OP)+'"'+(S.sel[r.OP]?" checked":"")+'></span>'+
    '<div class="an-c1"><div class="op">'+tipoLbl(r)+' '+h(r.OP)+(r._local||r._cat?' <span class="cat">'+h(catLbl(r))+'</span>':'')+(maqDaOP(r).some(maqBloq)?' <span class="mq-w" title="M\u00e1quina sem condi\u00e7\u00f5es de uso">M\u00e1quina parada</span>':'')+'</div><div class="an-p" title="'+h(r.DESCRPROD)+'">'+h(r.DESCRPROD||"")+'</div><div class="an-m">'+h(r.NOMEPARC||"")+(r._obra?' \u00b7 '+h(r._obra):'')+'</div></div>'+
    '<div class="an-c2"><span class="st" style="--sc:'+s.color+'">'+h(s.label)+'</span><div class="an-m">'+(r._resp?h(r._resp):'<i class="nd">sem respons\u00e1vel</i>')+'</div>'+updBadge(ukey(r))+'</div>'+
    '<div class="an-c3">'+pipeHTML(r)+'</div>'+
    '<div class="an-c4">'+(p.fim?(p.cancel?'<span class="pz">Cancelada</span>':'<span class="pz ok">Conclu\u00edda<br>'+fD(p.dt)+'</span>'):'<div class="pz '+p.cls+'" title="'+fD(p.dt)+'"><b>'+fD(p.dt).slice(0,5)+'</b><br><i class="pzb">'+p.txt+'</i></div>')+'</div></div>';}).join("")+
  (sr.length>S.andLim?'<button class="more" id="aMore">Mostrar mais ('+fN(sr.length-S.andLim)+')</button>':'')+'</div></div>';
}
function focusHead(k,list){var s=C.statuses[k];if(!s)return "";var late=list.filter(function(r){return ageCls(r)!=="";}).length,crit=list.filter(function(r){return ageCls(r)==="c";}).length,L=cycleList(),pos=L.indexOf(k);
 return '<div class="fo-h" style="--sc:'+s.color+'"><span class="fo-dot"></span><div><div class="fo-l">Etapa'+(S.cycle&&pos>=0?' '+(pos+1)+' de '+L.length:'')+'</div><div class="fo-t">'+h(s.label)+'</div></div><div class="fo-k"><b>'+list.length+'</b><span>Ordens de Produ\u00e7\u00e3o</span></div>'+(s.final?'':'<div class="fo-k w"><b>'+late+'</b><span>atrasadas</span></div><div class="fo-k c"><b>'+crit+'</b><span>cr\u00edticas</span></div>')+(S.cycle?'<div class="fo-nx">'+L.map(function(x){return '<i class="'+(x===k?"on":"")+'" style="background:'+C.statuses[x].color+'"></i>';}).join("")+'</div>':'')+'</div>'+(S.cycle?'<div class="cy-bar"><i style="animation-duration:'+Math.max(5,C.cycleSec)+'s"></i></div>':'');}
/* ---------- modo colaborador ---------- */
function nm(s){return String(s||"").trim().toUpperCase();}
function equipeList(){
 var base=(C.equipe&&C.equipe.length)?C.equipe:(S.demo?[{nome:"CA\u00cdQUE GOMES",papel:"admin",usuario:"caique.gomes"}].concat(DEMO_GEST.map(function(n){return {nome:n,papel:"gestor"};})).concat(DEMO_COLAB.map(function(n){return {nome:n,papel:"colab"};})):[]);
 var L=base.map(function(p){return {nome:nm(p.nome),cod:p.cod||"",papel:(p.papel==="admin"||p.papel==="gestor")?p.papel:"colab",usuario:p.usuario||"",senha:p.senha||""};}).filter(function(p){return p.nome;}),have={};L.forEach(function(p){have[p.nome]=1;});
 S.rows.forEach(function(r){var n=nm(r._resp);if(n&&!have[n]){have[n]=1;L.push({papel:"colab",nome:n,cod:r.RESP&&/^\d+$/.test(String(r.RESP))&&nm(r.RESPNOME)===n?String(r.RESP):""});}});
 return L.sort(function(a,b){return a.nome>b.nome?1:-1;});
}
function equipeOpts(cur){cur=nm(cur);return '<option value="">\u2014 sem respons\u00e1vel \u2014</option>'+equipeList().filter(function(p){return p.papel==="colab";}).map(function(p){return '<option value="'+h(p.nome)+'"'+(p.nome===cur?" selected":"")+'>'+h(p.nome)+'</option>';}).join("");}
/* ---------- atribui\u00e7\u00e3o de respons\u00e1vel (gestor) ---------- */
function snkSave(entity,pkField,pk,field,value){
 var body={serviceName:"DatasetSP.save",requestBody:{entityName:entity,standAlone:false,fields:[field],records:[{pk:{},values:{"0":value==null?"":String(value)}}]}};
 body.requestBody.records[0].pk[pkField]=String(pk);
 return fetch(location.origin+"/mge/service.sbr?serviceName=DatasetSP.save&outputType=json",{method:"POST",credentials:"include",headers:{"Content-Type":"application/json"},body:JSON.stringify(body)})
  .then(function(rs){return rs.json();}).then(function(js){if(String(js.status)!=="1"){var m=js.statusMessage||"erro";try{m=decodeURIComponent(escape(atob(m)));}catch(e){}throw new Error(m);}return js;});
}
function assign(ops,nome){
 nome=nm(nome);var p=equipeList().filter(function(x){return x.nome===nome;})[0]||{nome:nome,cod:""};
 var rows=S.rows.filter(function(r){return ops.indexOf(String(r.OP))>=0;});if(!rows.length)return;
 function aplica(r){r.RESPNOME=nome||null;r.RESP=p.cod||nome||null;r._resp=nome;r._respObs=false;r._s=norm([r._s,nome].join(" "));}
 if(S.demo){rows.forEach(aplica);S.sel={};render();if($("dr").classList.contains("on"))openOP(rows[0].OP);toast(rows.length+(rows.length>1?" Ordens":" Ordem")+" de Produ\u00e7\u00e3o"+(nome?" atribu\u00edda"+(rows.length>1?"s":"")+" a "+nome:" sem respons\u00e1vel")+" (demonstra\u00e7\u00e3o)");return;}
 var F=M("cab","resp");
 if(!F){toast("Mapeie o campo Respons\u00e1vel atual em Personalizar > Fonte de dados");openCfg("dados");return;}
 if(!C.wr.on||!C.wr.entity){toast("Grava\u00e7\u00e3o no Sankhya desligada. Ative em Personalizar > Equipe");openCfg("equipe");return;}
 var val=C.wr.tipo==="cod"?p.cod:nome;
 if(nome&&C.wr.tipo==="cod"&&!val){toast("Informe o c\u00f3digo de usu\u00e1rio de "+nome+" em Personalizar > Equipe");openCfg("equipe");return;}
 if(!confirm("Gravar respons\u00e1vel "+(nome||"(vazio)")+" em "+rows.length+' Ordem de Produ\u00e7\u00e3o(s) no Sankhya?\nCampo '+F+" da entidade "+C.wr.entity+"."))return;
 var ok=0,err=[];
 rows.reduce(function(pp,r){return pp.then(function(){return snkSave(C.wr.entity,M("cab","op"),r.OP,F,val).then(function(){aplica(r);ok++;}).catch(function(e){err.push("Ordem de Produ\u00e7\u00e3o "+r.OP+": "+e.message);});});},Promise.resolve())
  .then(function(){S.sel={};render();if($("dr").classList.contains("on"))openOP(rows[0].OP);toast(ok+" gravada(s)"+(err.length?" \u00b7 "+err.length+" com erro":""));if(err.length)console.warn(err);});
}
function collabs(){
 var M={};function get(n){n=nm(n);if(!n)return null;return M[n]||(M[n]={n:n,ops:[],os:[]});}
 var EQ={};equipeList().forEach(function(p){EQ[p.nome]=p;if(p.papel==="colab")get(p.nome);});
 S.rows.forEach(function(r){
  if(!isFinal(r)&&r._resp&&r._tipo==="OS"){var gx=get(r._resp);if(gx)gx.os.push({r:r,o:{NUMOS:r.OP,SIT:"Aberta",DTABER:r.DATA,DTPREV:r.PRAZO,RESPNOME:r._resp}});return;}
  if(!isFinal(r)&&r._resp){var g=get(r._resp);if(g)g.ops.push(r);}
  var o=osOf(r.NUOS);if(o&&!osFechada(o)&&(o.RESPNOME||o.RESP)){var g2=get(o.RESPNOME||o.RESP);if(g2)g2.os.push({r:r,o:o});}
 });
 return Object.keys(M).sort().map(function(k){var g=M[k];g.papel=(EQ[k]||{}).papel||"colab";g.late=g.ops.filter(function(r){return prazoOP(r).rest<0;}).length+g.os.filter(function(x){return x.o.DTPREV&&x.o.DTPREV<iso(today0());}).length;return g;});
}
function ini(n){var p=nm(n).split(/\s+/);return p.length>1?p[0].charAt(0)+p[p.length-1].charAt(0):(p[0]||"").slice(0,2);}
var AVC=[["#FDEBDC","#B2540C"],["#DBEAFE","#1D4ED8"],["#DCFCE7","#15803D"],["#EDE9FE","#6D28D9"],["#FCE7F3","#BE185D"],["#CFFAFE","#0E7490"],["#FEF3C7","#A16207"],["#E7E1D8","#2B2825"]];
function avc(n){var s=0;n=nm(n);for(var i=0;i<n.length;i++)s=(s*31+n.charCodeAt(i))%9973;return AVC[s%AVC.length];}
function avHTML(n,cls){var c=avc(n);return '<span class="av'+(cls?" "+cls:"")+'" style="background:'+c[0]+';color:'+c[1]+'">'+h(ini(n))+'</span>';}
function vColabHome(){
 var L=equipeList(),qq=norm(S.cmQ||"");if(qq)L=L.filter(function(g){return norm(g.nome).indexOf(qq)>=0;});
 var G=L.filter(function(p){return p.papel!=="colab";}).sort(function(a,b){return (a.papel==="admin"?0:1)-(b.papel==="admin"?0:1)||(a.nome>b.nome?1:-1);}),T=L.filter(function(p){return p.papel==="colab";});
 function tile(p){return '<button class="ch-t'+(p.papel!=="colab"?" gs":"")+'" data-who="'+h(p.nome)+'" data-pap="'+p.papel+'">'+avHTML(p.nome)+'<span class="ch-n">'+h(p.nome)+'</span>'+(p.papel==="admin"?'<span class="ch-adm">Administrador</span>':'')+'</button>';}
 function sec(t,arr,cls){return arr.length?'<section class="ch-sec"><h2>'+t+'<span>'+arr.length+'</span></h2><div class="ch-g '+(cls||"")+'">'+arr.map(tile).join("")+'</div></section>':'';}
 return '<div class="ch-w"><div class="ch-bar"><div class="srch ch-s">'+ic("srch")+'<input id="cmQ" placeholder="Procurar pelo nome" value="'+h(S.cmQ||"")+'" autocomplete="off"></div></div>'+
  (L.length?sec("Gestores",G,"gs")+sec("Equipe",T,""):'<div class="empty"><h3>Nenhum nome encontrado</h3><p>Cadastre a equipe em Personalizar &gt; Equipe.</p></div>')+'</div>';
}
/* ---------- situa\u00e7\u00e3o do servi\u00e7o (hist\u00f3rico por Ordem de Produ\u00e7\u00e3o / Ordem de Servi\u00e7o) ---------- */
var LSU="syntech.situacao.v1";
var SITU_DEF=[
 {id:"and",d:"Em andamento",c:"#F57F26",snk:"",t:"ambos"},
 {id:"tes",d:"Em teste / inspe\u00e7\u00e3o",c:"#7C3AED",snk:"",t:"op"},
 {id:"s6",d:"Aguardando gerar or\u00e7amento",c:"#2563EB",snk:"6",t:"os"},
 {id:"s7",d:"Aguardando autoriza\u00e7\u00e3o do or\u00e7amento",c:"#E6B800",snk:"7",t:"os"},
 {id:"mat",d:"Parado: falta material",c:"#E6B800",snk:"",t:"ambos",obs:1},
 {id:"cli",d:"Parado: aguardando cliente",c:"#E6B800",snk:"",t:"ambos",obs:1},
 {id:"imp",d:"Com problema",c:"#DD0021",snk:"",t:"ambos",obs:1},
 {id:"s19",d:"Servi\u00e7o n\u00e3o autorizado",c:"#DD0021",snk:"19",t:"os",fim:1},
 {id:"s21",d:"Equipamento entregue sem reparo",c:"#8A847D",snk:"21",t:"os",fim:1},
 {id:"pronto",d:"Pronto para entrega",c:"#16A34A",snk:"",t:"ambos",fim:1}
];
var SITU_PH={mat:"Qual material falta? Ex.: contator 12A, previs\u00e3o sexta",cli:"O que o cliente precisa enviar ou aprovar?",imp:"Descreva o problema",s19:"Motivo informado pelo cliente"};
function sitCat(){return (C.sitCat&&C.sitCat.length)?C.sitCat:SITU_DEF;}
function sitDef(k){var x=sitCat().filter(function(s){return s.id===k;})[0]||{id:k,d:k||"(sem situa\u00e7\u00e3o)",c:"#8A847D",snk:""};return [x.id,x.d,x.c,x.snk,x.t,x];}
function updAll(){try{return JSON.parse(localStorage.getItem(LSU)||"{}");}catch(e){return {};}}
function updSave(all){try{localStorage.setItem(LSU,JSON.stringify(all));}catch(e){toast("N\u00e3o foi poss\u00edvel salvar neste navegador");}}
function updNorm(L){L=(L||[]).slice().sort(function(a,b){return a.t-b.t;});L.forEach(function(u,i){u.seq=i+1;if(u.fim==null&&L[i+1])u.fim=L[i+1].t;});return L;}
function updOf(key){return updNorm(updAll()[key]).reverse();}
function updLast(key){return updOf(key)[0]||null;}
function quando(t){var m=Math.round((Date.now()-t)/60000);if(m<1)return "agora";if(m<60)return "h\u00e1 "+m+" min";var hh=Math.round(m/60);if(hh<24)return "h\u00e1 "+hh+" h";return "h\u00e1 "+Math.round(hh/24)+" d";}
function durMs(ms){var m=Math.max(0,Math.round(ms/60000));if(m<60)return m+" min";var hh=Math.floor(m/60);if(hh<24)return hh+" h"+(m%60?" "+(m%60)+" min":"");var d=Math.floor(hh/24);return d+(d===1?" dia":" dias")+(hh%24?" "+(hh%24)+" h":"");}
function dtHr(t){return new Date(t).toLocaleString("pt-BR",{day:"2-digit",month:"2-digit",year:"numeric",hour:"2-digit",minute:"2-digit"});}
function updBadge(key,full){var u=updLast(key);if(!u)return full?'<div class="up-n">Ningu\u00e9m informou a situa\u00e7\u00e3o ainda.</div>':'';var d=sitDef(u.sit);
 return '<div class="up-b" style="--uc:'+d[2]+'"><i></i><b>'+h(d[1])+'</b><span class="up-du">'+(d[5].fim?"":"h\u00e1 "+durMs(Date.now()-u.t))+'</span>'+(u.obs?'<span class="up-o">\u201c'+h(u.obs)+'\u201d</span>':'')+'<em>'+h(String(u.who).split(" ")[0])+' \u00b7 '+quando(u.t)+'</em></div>';}
function updModal(key,titulo){
 var who=S.cmWho||S.gestor||"Gestor",tipo=key.indexOf("os:")===0?"os":"op",last=updLast(key),sel=last?last.sit:"";
 var cat=sitCat().filter(function(s){return !s.t||s.t==="ambos"||s.t===tipo;});
 var colabs=equipeList().map(function(p){return p.nome;});
 var exe=last&&last.exe?last.exe:(colabs.indexOf(nm(who))>=0?nm(who):"");
 var agora=new Date(Date.now()-new Date().getTimezoneOffset()*60000).toISOString().slice(0,16);
 var ov=document.createElement("div");ov.className="lg-ov";
 ov.innerHTML='<form class="lg up"><h3>Informar situa\u00e7\u00e3o</h3><p>'+h(titulo)+(last?'<br><span class="up-cur">Atual: <b>'+h(sitDef(last.sit)[1])+'</b> h\u00e1 '+durMs(Date.now()-last.t)+'</span>':'')+'</p>'+
  '<div class="up-g">'+cat.map(function(s){return '<label class="up-op" style="--uc:'+s.c+'"><input type="radio" name="sit" value="'+h(s.id)+'"'+(s.id===sel?" checked":"")+'><i></i><span>'+h(s.d)+'</span>'+(s.snk?'<small>c\u00f3d. '+h(s.snk)+'</small>':'')+'</label>';}).join("")+'</div>'+
  '<label><span id="upObsL">Observa\u00e7\u00e3o</span><textarea id="upObs" rows="2" maxlength="300" placeholder="Opcional"></textarea></label>'+
  '<div class="up-2"><label>Executor<select id="upExe"><option value="">\u2014 n\u00e3o informado \u2014</option>'+colabs.map(function(n){return '<option'+(n===exe?" selected":"")+'>'+h(n)+'</option>';}).join("")+'</select></label>'+
  '<label>In\u00edcio<input type="datetime-local" id="upIni" value="'+agora+'" max="'+agora+'"></label></div>'+
  '<div class="up-err" id="upErr"></div>'+
  '<div class="lg-b"><button type="button" class="ib" id="upX">Cancelar</button><button type="submit" class="ib pri">Salvar situa\u00e7\u00e3o</button></div><div class="lg-d">Registrado por <b>'+h(who)+'</b>'+(last?' \u00b7 a situa\u00e7\u00e3o anterior ser\u00e1 encerrada nesse hor\u00e1rio':'')+'</div></form>';
 document.body.appendChild(ov);function fechar(){ov.remove();}
 ov.addEventListener("click",function(e){if(e.target===ov)fechar();});$("upX").onclick=fechar;
 function obsReq(){var r=ov.querySelector("input[name=sit]:checked"),s=r?sitDef(r.value)[5]:null;$("upObs").placeholder=s&&SITU_PH[s.id]?SITU_PH[s.id]:"Opcional";$("upObsL").textContent=s&&s.obs?"Observa\u00e7\u00e3o (obrigat\u00f3ria)":"Observa\u00e7\u00e3o";}
 ov.addEventListener("change",function(e){if(e.target.name==="sit")obsReq();});obsReq();
 ov.querySelector("form").onsubmit=function(e){e.preventDefault();
  var r=ov.querySelector("input[name=sit]:checked"),err=$("upErr");
  if(!r){err.textContent="Escolha a situa\u00e7\u00e3o.";return;}
  var s=sitDef(r.value)[5],obs=$("upObs").value.trim().slice(0,300);
  if(s.obs&&!obs){err.textContent="Para \u201c"+s.d+"\u201d descreva na observa\u00e7\u00e3o.";$("upObs").focus();return;}
  var t=$("upIni").value?new Date($("upIni").value).getTime():Date.now();if(!t||isNaN(t))t=Date.now();
  var all=updAll(),L=updNorm(all[key]),prev=L[L.length-1];
  if(prev&&t<prev.t){err.textContent="O in\u00edcio n\u00e3o pode ser antes da situa\u00e7\u00e3o atual ("+dtHr(prev.t)+").";return;}
  if(prev&&prev.sit===s.id&&!obs){err.textContent="Essa j\u00e1 \u00e9 a situa\u00e7\u00e3o atual.";return;}
  if(prev&&prev.fim==null)prev.fim=t;
  L.push({seq:(prev?prev.seq:0)+1,t:t,fim:s.fim?t:null,sit:s.id,obs:obs,who:who,exe:$("upExe").value});
  all[key]=L;updSave(all);
  fechar();render();if($("dr").classList.contains("on")){openOP(S.drOP);}toast("Situa\u00e7\u00e3o registrada: "+s.d);};
}
function updHist(key){var L=updOf(key);if(!L.length)return '<div class="up-n">Nenhuma situa\u00e7\u00e3o registrada.</div>';
 var tot={},soma=0,now=Date.now();L.forEach(function(u){var d=(u.fim==null?now:u.fim)-u.t;tot[u.sit]=(tot[u.sit]||0)+d;soma+=d;});
 var ks=Object.keys(tot).sort(function(a,b){return tot[b]-tot[a];});
 var bar=soma>0?'<div class="us-bar">'+ks.map(function(k){return tot[k]>0?'<i style="flex:'+tot[k]+';background:'+sitDef(k)[2]+'" title="'+h(sitDef(k)[1])+': '+durMs(tot[k])+'"></i>':'';}).join("")+'</div><div class="us-lg">'+ks.filter(function(k){return tot[k]>0;}).map(function(k){return '<span><i style="background:'+sitDef(k)[2]+'"></i>'+h(sitDef(k)[1])+' <b>'+durMs(tot[k])+'</b></span>';}).join("")+'</div>':'';
 return '<div class="us">'+bar+'<div class="us-tw"><table class="us-t"><thead><tr><th>Seq.</th><th>In\u00edcio</th><th>Fim</th><th>Dura\u00e7\u00e3o</th><th>Situa\u00e7\u00e3o</th><th>Observa\u00e7\u00e3o</th><th>Registrado por</th><th>Executor</th></tr></thead><tbody>'+
  L.map(function(u,i){var d=sitDef(u.sit),atual=i===0&&u.fim==null;return '<tr class="'+(atual?"at":"")+'"><td>'+u.seq+'</td><td>'+dtHr(u.t)+'</td><td>'+(u.fim!=null?dtHr(u.fim):'<span class="us-now">atual</span>')+'</td><td>'+(u.fim!=null&&u.fim===u.t?'-':durMs((u.fim==null?now:u.fim)-u.t))+'</td><td><span class="us-s" style="--uc:'+d[2]+'"><i></i>'+(d[3]?'<small>'+h(d[3])+'</small> ':'')+h(d[1])+'</span></td><td class="us-o">'+h(u.obs||"")+'</td><td>'+h(u.who||"")+'</td><td>'+h(u.exe||"")+'</td></tr>';}).join("")+'</tbody></table></div></div>';}
function sitSeedDemo(){
 if(!S.demo)return;var all=updAll();if(all.__seed)return;
 var sd=7,rnd2=function(){sd=(sd*9301+49297)%233280;return sd/233280;};
 var colab=equipeList().filter(function(p){return p.papel==="colab";}).map(function(p){return p.nome;}),G=DEMO_GEST;
 var opFlow=["and","mat","and","tes","imp","and","pronto"],osFlow=["s6","s7","and","cli","and","pronto"];
 S.rows.filter(function(r){return !isFinal(r);}).forEach(function(r,ix){if(ix%7===6)return;
  var key=(r._tipo==="OS"?"os:":"op:")+r.OP,flow=r._tipo==="OS"?osFlow:opFlow,n=1+Math.floor(rnd2()*4),gaps=[],L=[];for(var g=0;g<n;g++)gaps.push((0.3+rnd2()*1.6)*864e5);var t=Date.now()-(1+rnd2()*30)*36e5-gaps.slice(1).reduce(function(x,y){return x+y;},0);
  var start=Math.floor(rnd2()*2);
  for(var i=0;i<n;i++){var sit=flow[Math.min(start+i,flow.length-2)];var obs=sit==="mat"?"Falta disjuntor motor 10A, pedido feito ao almoxarifado":(sit==="imp"?"Bornes do contator com mau contato, trocar pe\u00e7a":(sit==="cli"?"Aguardando aprova\u00e7\u00e3o do layout pelo cliente":(sit==="s7"?"Or\u00e7amento enviado por e-mail":"")));
   L.push({seq:i+1,t:t,fim:null,sit:sit,obs:obs,who:i%2?G[ix%G.length]:(r._resp||colab[ix%colab.length]),exe:r._resp||""});t+=gaps[i+1]||0;}
  if(ix%9===4)L=L.slice(0,1).map(function(u){u.t=Date.now()-5*864e5;return u;});
  all[key]=updNorm(L);});
 all.__seed=1;updSave(all);}
function ukey(r){return (r._tipo==="OS"?"os:":"op:")+r.OP;}
function semAtualizacao(r){var u=updLast((r._tipo==="OS"?"os:":"op:")+r.OP);return !u||(Date.now()-u.t)>2*864e5;}
/* ===================== registros locais: m\u00e1quinas, ocorr\u00eancias, ordens, pe\u00e7as ===================== */
var LSR="syntech.reg.v1";
var NR12=["Prote\u00e7\u00e3o fixa ou m\u00f3vel ausente ou danificada","Bot\u00e3o de parada de emerg\u00eancia n\u00e3o funciona","Intertravamento ou dispositivo de seguran\u00e7a com falha","Partes m\u00f3veis ou de transmiss\u00e3o expostas","Instala\u00e7\u00e3o el\u00e9trica exposta ou danificada","Sinaliza\u00e7\u00e3o de seguran\u00e7a ausente ou ileg\u00edvel","Ru\u00eddo, vibra\u00e7\u00e3o ou aquecimento anormal","Sem manuten\u00e7\u00e3o ou sem registro de inspe\u00e7\u00e3o","Outro (descrever na observa\u00e7\u00e3o)"];
var CATS=["Montagem de quadros","Manuten\u00e7\u00e3o corretiva","Manuten\u00e7\u00e3o preventiva","Instala\u00e7\u00e3o","Outros servi\u00e7os"];
var REG=null;
function regLoad(){try{REG=JSON.parse(localStorage.getItem(LSR)||"null");}catch(e){REG=null;}
 if(!REG){REG={maq:[],ocorr:[],ordens:[],vinc:{},pecas:[],seq:0,pe\u00e7asOP:{}};
  if(!HAS_SNK){
   REG.maq=[["MQ-01","Furadeira de bancada","Linha 1"],["MQ-02","Bancada de montagem 1","Linha 1"],["MQ-03","Bancada de montagem 2","Linha 2"],["MQ-04","Prensa de terminais hidr\u00e1ulica","Linha 1"],["MQ-05","Policorte","Oficina"],["MQ-06","Esmerilhadeira de bancada","Oficina"],["MQ-07","Dobradeira de barramento","Linha 2"],["MQ-08","Bancada de testes el\u00e9tricos","Teste"]].map(function(x){return {tag:x[0],nome:x[1],local:x[2]};});
   var t=Date.now();
   REG.ocorr=[{id:1,t:t-26*3600e3,tag:"MQ-05",sit:"bloq",itens:[0,3],obs:"Capa de prote\u00e7\u00e3o do disco quebrada",op:null,who:"CARLA DIAS"},
              {id:2,t:t-50*3600e3,tag:"MQ-06",sit:"bloq",itens:[1],obs:"Bot\u00e3o de emerg\u00eancia travado",op:null,who:"HEITOR MENDES"},
              {id:3,t:t-20*3600e3,tag:"MQ-06",sit:"lib",itens:[],obs:"Bot\u00e3o substitu\u00eddo e testado",op:null,who:"JULIA"}];
   REG.pecas=[["PC-1001","Contator tripolar 12A 220V"],["PC-1002","Disjuntor motor 4-6,3A"],["PC-1003","Rel\u00e9 t\u00e9rmico 6-10A"],["PC-1004","Caixa met\u00e1lica 400x300x200 IP65"],["PC-1005","Botoeira liga/desliga 22mm"],["PC-1006","Sinaleiro LED 22mm 220V"],["PC-1007","Borne passante 4mm\u00b2"],["PC-1008","Trilho DIN 35mm"],["PC-1009","Cabo flex\u00edvel 2,5mm\u00b2"],["PC-1010","Canaleta 30x50"],["PC-1011","Fonte 24Vcc 2,5A"],["PC-1012","Inversor de frequ\u00eancia 2CV"],["PC-2001","Rolamento 6203 2RS"],["PC-2002","Selo mec\u00e2nico 5/8\""],["PC-2003","Capacitor de partida 250\u00b5F"]].map(function(x){return {cod:x[0],desc:x[1]};});
  }
  regSave();}
 REG.ocorr=REG.ocorr||[];REG.ordens=REG.ordens||[];REG.vinc=REG.vinc||{};REG.pecas=REG.pecas||[];REG.maq=REG.maq||[];REG.pop=REG.pop||{};
}
function regSave(){try{localStorage.setItem(LSR,JSON.stringify(REG));}catch(e){toast("N\u00e3o foi poss\u00edvel salvar o registro");}}
function maqOf(tag){return REG.maq.filter(function(m){return m.tag===tag;})[0]||{tag:tag,nome:tag,local:""};}
function maqLast(tag){var L=REG.ocorr.filter(function(o){return o.tag===tag;}).sort(function(a,b){return b.t-a.t;});return L[0]||null;}
function maqBloq(tag){var l=maqLast(tag);return !!(l&&l.sit==="bloq");}
function maqDaOP(r){var k=String(r.OP);if(REG.vinc[k])return REG.vinc[k];if(!HAS_SNK&&REG.maq.length&&!r._local){var n=parseInt(r.OP,10)||0,a=REG.maq[n%REG.maq.length].tag,b=REG.maq[(n*7+3)%REG.maq.length].tag;return a===b?[a]:[a,b];}return [];}
function tipoLbl(r){return r._tipo==="OS"?"Ordem de Servi\u00e7o":"Ordem de Produ\u00e7\u00e3o";}
function catLbl(r){return r._cat||"Montagem de quadros";}
function mqChips(r,interativo){var L=maqDaOP(r);if(!L.length)return "";
 return '<div class="mq"><span class="mq-l">M\u00e1quinas</span>'+L.map(function(tag){var m=maqOf(tag),b=maqBloq(tag);
  return '<button class="mq-c'+(b?" bl":"")+'"'+(interativo?' data-mq="'+h(tag)+'" data-mop="'+h(r.OP)+'"':' tabindex="-1"')+' title="'+h(m.nome)+(b?" \u00b7 SEM CONDI\u00c7\u00d5ES DE USO":"")+'"><i></i>'+h(tag)+' <span>'+h(m.nome)+'</span></button>';}).join("")+'</div>';}
/* ---- reportar m\u00e1quina ---- */
function mqModal(tag,op){
 var m=maqOf(tag),b=maqBloq(tag),last=maqLast(tag),who=S.cmWho||S.gestor||"Gestor";
 var ov=document.createElement("div");ov.className="lg-ov";
 ov.innerHTML='<form class="lg up mqf"><h3>'+h(m.tag)+' \u00b7 '+h(m.nome)+'</h3><p>'+h(m.local||"")+(op?' \u00b7 '+tipoLbl(S.rows.filter(function(r){return String(r.OP)===String(op);})[0]||{})+' '+h(op):'')+'</p>'+
  (b?'<div class="mq-al">Esta m\u00e1quina j\u00e1 est\u00e1 marcada como <b>sem condi\u00e7\u00f5es de uso</b> desde '+new Date(last.t).toLocaleString("pt-BR",{day:"2-digit",month:"2-digit",hour:"2-digit",minute:"2-digit"})+' ('+h(last.who)+').</div>':'')+
  '<div class="up-g"><label class="up-op" style="--uc:#16A34A"><input type="radio" name="ms" value="ok"'+(b?"":" checked")+'><i></i>Em condi\u00e7\u00f5es de uso</label><label class="up-op" style="--uc:#DD0021"><input type="radio" name="ms" value="bloq"'+(b?" checked":"")+'><i></i>Sem condi\u00e7\u00f5es de uso</label></div>'+
  '<div class="nr" id="nrBox"><div class="nr-h">O que foi encontrado <small>(itens de seguran\u00e7a \u00b7 NR-12)</small></div>'+NR12.map(function(t,i){return '<label><input type="checkbox" value="'+i+'"> '+t+'</label>';}).join("")+'</div>'+
  '<label>Observa\u00e7\u00e3o<textarea id="mqObs" rows="3" maxlength="400" placeholder="Descreva o problema. Ex.: capa de prote\u00e7\u00e3o do disco quebrada"></textarea></label>'+
  '<div class="lg-e" id="mqE"></div><div class="lg-b"><button type="button" class="ib" id="mqX">Cancelar</button><button type="submit" class="ib pri">Enviar para a gest\u00e3o</button></div><div class="lg-d">Registrado por <b>'+h(who)+'</b>. O checklist ajuda a relatar; n\u00e3o substitui a avalia\u00e7\u00e3o de risco por profissional habilitado.</div></form>';
 document.body.appendChild(ov);function fechar(){ov.remove();}
 var f=ov.querySelector("form");function sync(){$("nrBox").style.display=f.querySelector("input[name=ms]:checked").value==="bloq"?"":"none";}
 [].forEach.call(f.querySelectorAll("input[name=ms]"),function(e){e.onchange=sync;});sync();
 ov.addEventListener("click",function(e){if(e.target===ov)fechar();});$("mqX").onclick=fechar;
 f.onsubmit=function(e){e.preventDefault();var sit=f.querySelector("input[name=ms]:checked").value,it=[].map.call(f.querySelectorAll("#nrBox input:checked"),function(c){return +c.value;}),obs=$("mqObs").value.trim();
  if(sit==="bloq"&&!it.length&&!obs){$("mqE").textContent="Marque o que foi encontrado ou descreva o problema.";return;}
  if(sit==="ok"&&!b){fechar();toast("M\u00e1quina em condi\u00e7\u00f5es: nada a registrar");return;}
  REG.ocorr.push({id:Date.now(),t:Date.now(),tag:tag,sit:sit==="bloq"?"bloq":"lib",itens:sit==="bloq"?it:[],obs:obs,op:op||null,who:who});regSave();fechar();render();
  if($("dr").classList.contains("on")&&op)openOP(op);
  toast(sit==="bloq"?"Enviado para a gest\u00e3o: "+tag+" sem condi\u00e7\u00f5es de uso":tag+" liberada");};
}
/* ---- vis\u00e3o M\u00e1quinas (gestor) ---- */
function vMaquinas(){
 var bl=REG.maq.filter(function(m){return maqBloq(m.tag);}),abertas=S.rows.filter(function(r){return !isFinal(r);});
 function ordensDa(tag){return abertas.filter(function(r){return maqDaOP(r).indexOf(tag)>=0;});}
 var oc=REG.ocorr.slice().sort(function(a,b){return b.t-a.t;});
 return '<div class="mqv"><div class="mqv-bar"><div><h2>M\u00e1quinas e equipamentos</h2><p>'+REG.maq.length+' cadastradas \u00b7 <b class="'+(bl.length?"r":"")+'">'+bl.length+' sem condi\u00e7\u00f5es de uso</b></p></div><div class="sp"></div><button class="ib" id="mqAdd">+ Cadastrar m\u00e1quina</button><button class="ib pri" id="xlsGo">Exportar relat\u00f3rio Excel</button></div>'+
  '<div class="mqv-g">'+REG.maq.map(function(m){var b=maqBloq(m.tag),l=maqLast(m.tag),od=ordensDa(m.tag);
   return '<div class="mqk'+(b?" bl":"")+'"><div class="mqk-h"><b>'+h(m.tag)+'</b><span class="mqk-s">'+(b?"Sem condi\u00e7\u00f5es de uso":"Em condi\u00e7\u00f5es")+'</span></div><div class="mqk-n">'+h(m.nome)+'</div><div class="mqk-m">'+h(m.local||"")+' \u00b7 '+od.length+' ordem'+(od.length===1?"":"s")+' em aberto</div>'+
    (l?'<div class="mqk-o">'+(l.sit==="bloq"?h(l.itens.map(function(i){return NR12[i];}).join("; ")||"")+(l.obs?(l.itens.length?" \u2014 ":"")+h(l.obs):""):"Liberada"+(l.obs?": "+h(l.obs):""))+'<em>'+h(l.who)+' \u00b7 '+quando(l.t)+'</em></div>':'<div class="mqk-o"><em>Nenhuma ocorr\u00eancia registrada</em></div>')+
    '<div class="mqk-b"><button class="ib" data-mq="'+h(m.tag)+'">'+(b?"Liberar / atualizar":"Reportar problema")+'</button></div></div>';}).join("")+'</div>'+
  '<h3 class="mqv-t">Hist\u00f3rico de ocorr\u00eancias <span>'+oc.length+'</span></h3>'+(oc.length?'<div class="gw"><table class="g"><thead><tr><th>Data</th><th>M\u00e1quina</th><th>Situa\u00e7\u00e3o</th><th>O que foi encontrado</th><th>Ordem</th><th>Informado por</th></tr></thead><tbody>'+
   oc.map(function(o){var m=maqOf(o.tag);return '<tr style="cursor:default"><td>'+new Date(o.t).toLocaleString("pt-BR",{day:"2-digit",month:"2-digit",year:"numeric",hour:"2-digit",minute:"2-digit"})+'</td><td><b>'+h(o.tag)+'</b> '+h(m.nome)+'</td><td><span class="st" style="--sc:'+(o.sit==="bloq"?"#DD0021":"#16A34A")+'">'+(o.sit==="bloq"?"Sem condi\u00e7\u00f5es":"Liberada")+'</span></td><td style="white-space:normal;max-width:520px">'+h(o.itens.map(function(i){return NR12[i];}).join("; "))+(o.obs?(o.itens.length?" \u2014 ":"")+h(o.obs):"")+'</td><td>'+(o.op?h(o.op):"\u2014")+'</td><td>'+h(o.who)+'</td></tr>';}).join("")+'</tbody></table></div>':'<div class="hint">Nenhuma ocorr\u00eancia registrada.</div>')+'</div>';
}
function mqAddModal(){var ov=document.createElement("div");ov.className="lg-ov";
 ov.innerHTML='<form class="lg up"><h3>Cadastrar m\u00e1quina</h3><label>Tag<input id="mqT" placeholder="Ex.: MQ-09" required></label><label>Nome<input id="mqN" placeholder="Ex.: Furadeira de coluna" required></label><label>Local<input id="mqL" placeholder="Ex.: Linha 1"></label><div class="lg-b"><button type="button" class="ib" id="mqX2">Cancelar</button><button class="ib pri">Salvar</button></div></form>';
 document.body.appendChild(ov);function fechar(){ov.remove();}$("mqX2").onclick=fechar;
 ov.querySelector("form").onsubmit=function(e){e.preventDefault();var t=$("mqT").value.trim().toUpperCase();if(REG.maq.some(function(m){return m.tag===t;})){toast("Tag j\u00e1 existe");return;}REG.maq.push({tag:t,nome:$("mqN").value.trim(),local:$("mqL").value.trim()});regSave();fechar();render();toast("M\u00e1quina "+t+" cadastrada");};}
/* ---- nova ordem (gestor) ---- */
function novaOrdemModal(){
 var st0=stList().filter(function(k){return !C.statuses[k].final&&!C.statuses[k].hidden;})[0]||"";
 var pecas=[];
 var ov=document.createElement("div");ov.className="lg-ov";
 ov.innerHTML='<form class="lg up no"><h3>Registrar nova ordem</h3>'+
  '<div class="no-2"><label>Tipo<select id="noT"><option value="OP">Ordem de Produ\u00e7\u00e3o</option><option value="OS">Ordem de Servi\u00e7o</option></select></label><label>Categoria<select id="noC">'+CATS.map(function(c){return '<option>'+c+'</option>';}).join("")+'</select></label></div>'+
  '<label>O que ser\u00e1 feito *<input id="noD" required placeholder="Ex.: Manuten\u00e7\u00e3o do quadro de bombas do condom\u00ednio"></label>'+
  '<div class="no-2"><label>Cliente<input id="noCl" placeholder="Nome do cliente"></label><label>Obra / local<input id="noO" placeholder="Ex.: Residencial Jardim das Flores"></label></div>'+
  '<div class="no-2"><label>Respons\u00e1vel<select id="noR">'+equipeOpts("")+'</select></label><label>Prazo<input id="noP" type="date" value="'+addD(iso(today0()),7)+'"></label></div>'+
  '<div class="no-2"><label>Quantidade<input id="noQ" type="number" min="1" value="1"></label><label>Prioridade<select id="noPr"><option>Normal</option><option>Alta</option><option>Urgente</option></select></label></div>'+
  '<div class="no-s">M\u00e1quinas que ser\u00e3o usadas</div><div class="no-m">'+REG.maq.map(function(m){return '<label class="'+(maqBloq(m.tag)?"bl":"")+'"><input type="checkbox" value="'+h(m.tag)+'"'+(maqBloq(m.tag)?" disabled":"")+'> '+h(m.tag)+' \u00b7 '+h(m.nome)+(maqBloq(m.tag)?" (sem condi\u00e7\u00f5es)":"")+'</label>';}).join("")+'</div>'+
  '<div class="no-s">Pe\u00e7as e materiais (pelo c\u00f3digo do cat\u00e1logo)</div><div class="no-p"><input id="noPc" list="pcList" placeholder="Digite o c\u00f3digo ou o nome da pe\u00e7a"><input id="noPq" type="number" min="1" value="1" style="width:70px"><button type="button" class="ib" id="noPa">Adicionar</button></div><datalist id="pcList">'+REG.pecas.map(function(p){return '<option value="'+h(p.cod+" \u2014 "+p.desc)+'">';}).join("")+'</datalist><div id="noPl" class="no-pl"></div>'+
  '<label>Observa\u00e7\u00e3o<textarea id="noOb" rows="2" maxlength="400"></textarea></label>'+
  '<div class="lg-b"><button type="button" class="ib" id="noX">Cancelar</button><button class="ib pri">Registrar</button></div><div class="lg-d">Registrada por <b>'+h(S.gestor||"Gestor")+'</b>. Esta ordem fica no Syntech; n\u00e3o \u00e9 lan\u00e7ada no Sankhya.</div></form>';
 document.body.appendChild(ov);function fechar(){ov.remove();}$("noX").onclick=fechar;ov.addEventListener("click",function(e){if(e.target===ov)fechar();});
 function drawP(){$("noPl").innerHTML=pecas.map(function(p,i){return '<span>'+h(p.cod)+' \u00b7 '+h(p.desc)+' <b>\u00d7'+p.q+'</b><button type="button" data-prm="'+i+'">\u00d7</button></span>';}).join("");[].forEach.call(ov.querySelectorAll("[data-prm]"),function(b){b.onclick=function(){pecas.splice(+b.getAttribute("data-prm"),1);drawP();};});}
 $("noPa").onclick=function(){var v=$("noPc").value.trim();if(!v)return;var cod=v.split(" \u2014 ")[0].trim().toUpperCase(),c=REG.pecas.filter(function(p){return p.cod.toUpperCase()===cod||norm(p.desc)===norm(v);})[0];pecas.push({cod:c?c.cod:cod,desc:c?c.desc:(v.split(" \u2014 ")[1]||"n\u00e3o catalogada"),q:Math.max(1,+$("noPq").value||1)});$("noPc").value="";drawP();};
 ov.querySelector("form").onsubmit=function(e){e.preventDefault();REG.seq=(REG.seq||0)+1;var id=90000+REG.seq,tipo=$("noT").value;
  var o={id:id,tipo:tipo,cat:$("noC").value,desc:$("noD").value.trim(),cli:$("noCl").value.trim(),obra:$("noO").value.trim(),resp:$("noR").value,prazo:$("noP").value,qtd:+$("noQ").value||1,prio:$("noPr").value,obs:$("noOb").value.trim(),status:st0,criado:Date.now(),por:S.gestor||"Gestor"};
  REG.ordens.push(o);var mq=[].map.call(ov.querySelectorAll(".no-m input:checked"),function(c){return c.value;});if(mq.length)REG.vinc[String(id)]=mq;if(pecas.length)REG.pop[String(id)]=pecas;regSave();
  S.rows=S.rows.filter(function(r){return !r._local;}).concat(localRows());fechar();render();toast((tipo==="OS"?"Ordem de Servi\u00e7o ":"Ordem de Produ\u00e7\u00e3o ")+id+" registrada");};
}
function localRows(){return REG.ordens.map(function(o){var dt=iso(new Date(o.criado));
 return prepRow({OP:o.id,STATUS:o.status,DATA:dt,DHINC:dt+" "+new Date(o.criado).toTimeString().slice(0,5),CODPROD:"\u2014",DESCRPROD:o.desc,QTD:o.qtd,NOMEPARC:o.cli,OBRA:o.obra,RESPNOME:o.resp||null,PRAZO:o.prazo||null,OBS:o.obs,NOMEUSU:o.por,_local:1,_tipo:o.tipo,_cat:o.cat,_prio:o.prio,ITENS:(REG.pop[String(o.id)]||[]).length});});}
/* ---- excel (xlsx sem depend\u00eancias) ---- */
var CRCT=(function(){var t=[];for(var n=0;n<256;n++){var c=n;for(var k=0;k<8;k++)c=c&1?0xEDB88320^(c>>>1):c>>>1;t[n]=c>>>0;}return t;})();
function crc32(b){var c=0xFFFFFFFF;for(var i=0;i<b.length;i++)c=CRCT[(c^b[i])&255]^(c>>>8);return (c^0xFFFFFFFF)>>>0;}
function zipStore(files){var enc=new TextEncoder(),parts=[],cen=[],off=0;
 function u16(v){return [v&255,(v>>8)&255];}function u32(v){return [v&255,(v>>8)&255,(v>>16)&255,(v>>>24)&255];}
 files.forEach(function(f){var nm=enc.encode(f[0]),d=enc.encode(f[1]),c=crc32(d);
  var lh=[].concat([0x50,0x4b,3,4],u16(20),u16(0x800),u16(0),u16(0),u16(0),u32(c),u32(d.length),u32(d.length),u16(nm.length),u16(0));
  parts.push(new Uint8Array(lh),nm,d);
  cen.push([].concat([0x50,0x4b,1,2],u16(20),u16(20),u16(0x800),u16(0),u16(0),u16(0),u32(c),u32(d.length),u32(d.length),u16(nm.length),u16(0),u16(0),u16(0),u16(0),u32(0),u32(off)),nm);
  off+=lh.length+nm.length+d.length;});
 var cs=0;cen.forEach(function(x,i){if(i%2===0){parts.push(new Uint8Array(x));cs+=x.length;}else{parts.push(x);cs+=x.length;}});
 parts.push(new Uint8Array([].concat([0x50,0x4b,5,6],u16(0),u16(0),u16(files.length),u16(files.length),u32(cs),u32(off),u16(0))));
 return new Blob(parts,{type:"application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"});}
function xesc(s){return String(s==null?"":s).replace(/[&<>"]/g,function(c){return {"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;"}[c];}).replace(/[\x00-\x08\x0b\x0c\x0e-\x1f]/g,"");}
function colL(i){var s="";i++;while(i>0){var m=(i-1)%26;s=String.fromCharCode(65+m)+s;i=Math.floor((i-1)/26);}return s;}
function sheetXML(rows,widths){return '<?xml version="1.0" encoding="UTF-8" standalone="yes"?><worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main"><sheetViews><sheetView workbookViewId="0"><pane ySplit="1" topLeftCell="A2" activePane="bottomLeft" state="frozen"/></sheetView></sheetViews><cols>'+widths.map(function(w,i){return '<col min="'+(i+1)+'" max="'+(i+1)+'" width="'+w+'" customWidth="1"/>';}).join("")+'</cols><sheetData>'+
 rows.map(function(r,ri){return '<row r="'+(ri+1)+'">'+r.map(function(v,ci){var ref=colL(ci)+(ri+1),s=ri===0?' s="1"':' s="2"';return typeof v==="number"?'<c r="'+ref+'"'+s+'><v>'+v+'</v></c>':'<c r="'+ref+'"'+s+' t="inlineStr"><is><t xml:space="preserve">'+xesc(v)+'</t></is></c>';}).join("")+'</row>';}).join("")+'</sheetData><autoFilter ref="A1:'+colL(rows[0].length-1)+Math.max(1,rows.length)+'"/></worksheet>';}
function exportXLSX(){
 var dt=function(t){return new Date(t).toLocaleString("pt-BR",{day:"2-digit",month:"2-digit",year:"numeric",hour:"2-digit",minute:"2-digit"});};
 var s1=[["Data e hora","Tag","M\u00e1quina","Local","Situa\u00e7\u00e3o","O que foi encontrado (NR-12)","Observa\u00e7\u00e3o","Ordem vinculada","Informado por"]].concat(REG.ocorr.slice().sort(function(a,b){return b.t-a.t;}).map(function(o){var m=maqOf(o.tag);return [dt(o.t),o.tag,m.nome,m.local||"",o.sit==="bloq"?"Sem condi\u00e7\u00f5es de uso":"Liberada",o.itens.map(function(i){return NR12[i];}).join("; "),o.obs||"",o.op?String(o.op):"",o.who];}));
 var s2=[["Tag","M\u00e1quina","Local","Situa\u00e7\u00e3o atual","\u00daltima ocorr\u00eancia","Por","Ordens em aberto"]].concat(REG.maq.map(function(m){var l=maqLast(m.tag);return [m.tag,m.nome,m.local||"",maqBloq(m.tag)?"Sem condi\u00e7\u00f5es de uso":"Em condi\u00e7\u00f5es",l?dt(l.t):"",l?l.who:"",S.rows.filter(function(r){return !isFinal(r)&&maqDaOP(r).indexOf(m.tag)>=0;}).length];}));
 var all=updAll(),s3=[["Ordem","Tipo","Categoria","Descri\u00e7\u00e3o","Cliente","Obra","Respons\u00e1vel","Prazo","Situa\u00e7\u00e3o informada","Observa\u00e7\u00e3o","Informado por","Quando"]];
 S.rows.filter(function(r){return !isFinal(r);}).forEach(function(r){var u=updLast(ukey(r)),d=u?sitDef(u.sit):null;s3.push([String(r.OP),tipoLbl(r),catLbl(r),r.DESCRPROD||"",r.NOMEPARC||"",r._obra||"",r._resp||"",fD(prazoOP(r).dt),d?d[1]:"",u?u.obs:"",u?u.who:"",u?dt(u.t):""]);});
 var s4=[["Ordem","C\u00f3digo da pe\u00e7a","Descri\u00e7\u00e3o","Quantidade"]];Object.keys(REG.pop).forEach(function(k){REG.pop[k].forEach(function(p){s4.push([k,p.cod,p.desc,p.q]);});});
 var names=["Ocorr\u00eancias de m\u00e1quinas","M\u00e1quinas","Situa\u00e7\u00e3o das ordens","Pe\u00e7as por ordem"],sheets=[sheetXML(s1,[18,9,28,12,20,60,40,14,18]),sheetXML(s2,[9,28,12,20,18,18,14]),sheetXML(s3,[10,18,20,40,26,26,18,12,24,40,18,18]),sheetXML(s4,[10,16,40,12])];
 var files=[["[Content_Types].xml",'<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types"><Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/><Default Extension="xml" ContentType="application/xml"/><Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/><Override PartName="/xl/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml"/>'+sheets.map(function(s,i){return '<Override PartName="/xl/worksheets/sheet'+(i+1)+'.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>';}).join("")+'</Types>'],
  ["_rels/.rels",'<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/></Relationships>'],
  ["xl/workbook.xml",'<?xml version="1.0" encoding="UTF-8" standalone="yes"?><workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships"><sheets>'+names.map(function(n,i){return '<sheet name="'+xesc(n)+'" sheetId="'+(i+1)+'" r:id="rId'+(i+1)+'"/>';}).join("")+'</sheets><definedNames>'+names.map(function(n,i){return '<definedName name="_xlnm._FilterDatabase" localSheetId="'+i+'" hidden="1">\''+xesc(n)+'\'!$A$1:$'+colL([s1,s2,s3,s4][i][0].length-1)+'$'+[s1,s2,s3,s4][i].length+'</definedName>';}).join("")+'</definedNames></workbook>'],
  ["xl/_rels/workbook.xml.rels",'<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'+sheets.map(function(s,i){return '<Relationship Id="rId'+(i+1)+'" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet'+(i+1)+'.xml"/>';}).join("")+'<Relationship Id="rId'+(sheets.length+1)+'" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles" Target="styles.xml"/></Relationships>'],
  ["xl/styles.xml",'<?xml version="1.0" encoding="UTF-8" standalone="yes"?><styleSheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main"><fonts count="2"><font><sz val="11"/><name val="Calibri"/></font><font><b/><sz val="11"/><color rgb="FFFFFFFF"/><name val="Calibri"/></font></fonts><fills count="3"><fill><patternFill patternType="none"/></fill><fill><patternFill patternType="gray125"/></fill><fill><patternFill patternType="solid"><fgColor rgb="FFF57F26"/><bgColor indexed="64"/></patternFill></fill></fills><borders count="1"><border><left/><right/><top/><bottom/><diagonal/></border></borders><cellStyleXfs count="1"><xf numFmtId="0" fontId="0" fillId="0" borderId="0"/></cellStyleXfs><cellXfs count="3"><xf numFmtId="0" fontId="0" fillId="0" borderId="0" xfId="0"/><xf numFmtId="0" fontId="1" fillId="2" borderId="0" xfId="0" applyFont="1" applyFill="1"/><xf numFmtId="0" fontId="0" fillId="0" borderId="0" xfId="0" applyAlignment="1"><alignment vertical="top" wrapText="1"/></xf></cellXfs><cellStyles count="1"><cellStyle name="Normal" xfId="0" builtinId="0"/></cellStyles></styleSheet>']];
 sheets.forEach(function(s,i){files.push(["xl/worksheets/sheet"+(i+1)+".xml",s]);});
 var b=zipStore(files),a=document.createElement("a");a.href=URL.createObjectURL(b);a.download="syntech_relatorio_"+iso(new Date())+".xlsx";document.body.appendChild(a);a.click();setTimeout(function(){URL.revokeObjectURL(a.href);a.remove();},600);toast("Relat\u00f3rio Excel gerado");
}

function prazoFrase(d){if(!d)return {t:"Sem prazo definido",c:""};var n=dDiff(iso(today0()),d);
 if(n<0)return {t:"Atrasada h\u00e1 "+fDurC(-n),c:"c"};if(n===0)return {t:"Vence hoje",c:"w"};if(n===1)return {t:"Vence amanh\u00e3",c:"w"};return {t:"Vence em "+fDurC(n),c:""};}
function cuCard(it){
 var r=it.r,os=it.t==="os",o=os?it.x.o:null,st=fluxoSteps(r),fin=isFinal(r);
 var d=os?o.DTPREV:prazoOP(r).dt,pf=prazoFrase(d);
 var feitos=st.filter(function(x){return x.ok;}).length,pr=st.filter(function(x){return !x.ok;})[0];
 var tipo=os?"Ordem de Servi\u00e7o":tipoLbl(r),num=os?o.NUMOS:r.OP;
 var situ=os?(osLabel(o)||"Aberta"):stI(r.STATUS).label;
 var agora=os?"Executar o servi\u00e7o e fechar a Ordem de Servi\u00e7o":(pr?"Aguardando: "+pr.t.split(" (")[0].replace(/^Nota fiscal de /,"nota fiscal de "):"Concluir a produ\u00e7\u00e3o");
 var esp=!os&&pr&&st.wait!=null?" \u00b7 h\u00e1 "+fDurC(st.wait):"";
 return '<article class="tk '+pf.c+'" data-op="'+h(r.OP)+'">'+
  '<div class="tk-l"><span class="tk-t">'+tipo+'</span><b class="tk-n">'+h(num)+'</b><span class="tk-s">'+h(situ.charAt(0)+situ.slice(1).toLowerCase())+'</span><span class="cat">'+h(catLbl(r))+'</span></div>'+
  '<div class="tk-m"><h3>'+h(r.DESCRPROD||"")+'</h3>'+
   '<p class="tk-w">'+(r._obra?'<span><i>Obra</i>'+h(r._obra)+'</span>':'')+(r.NOMEPARC?'<span><i>Cliente</i>'+h(r.NOMEPARC)+'</span>':'')+(os&&!r._local?'<span><i>Produ\u00e7\u00e3o</i>'+h(r.OP)+'</span>':'<span><i>Quantidade</i>'+fN(r.QTD||1)+'</span>')+'</p>'+
   '<div class="tk-a"><span class="tk-pb"><i style="width:'+Math.round(feitos*100/st.length)+'%"></i></span><span>'+(os?"Aberta em "+fD(o.DTABER):"Passo "+Math.min(feitos+1,st.length)+" de "+st.length)+'</span><b>'+h(agora)+esp+'</b></div>'+updBadge(os?"os:"+num:"op:"+num)+mqChips(r,true)+'</div>'+
  '<div class="tk-d"><span class="tk-dl">'+pf.t+'</span>'+(d?'<span class="tk-dd">Prazo '+fD(d)+'</span>':'')+'<button class="ib up-btn" data-upd="'+(os?"os:":"op:")+h(num)+'" data-ut="'+h(tipo+" "+num+" \u00b7 "+(r.DESCRPROD||""))+'">Informar situa\u00e7\u00e3o</button></div></article>';
}
function cuBucket(it){var d=it.t==="os"?it.x.o.DTPREV:prazoOP(it.r).dt,hoje=iso(today0());if(!d)return "prox";return d<hoje?"atr":(d===hoje?"hoje":"prox");}
function vColabUser(n){
 var g=collabs().filter(function(x){return x.n===n;})[0]||{n:n,ops:[],os:[]};
 var items=g.ops.map(function(r){return {t:"op",r:r};}).concat(g.os.map(function(x){return {t:"os",x:x,r:x.r};}));
 items.forEach(function(i){i.b=cuBucket(i);i.d=(i.t==="os"?i.x.o.DTPREV:prazoOP(i.r).dt)||"9";});
 items.sort(function(a,b){return a.d>b.d?1:-1;});
 var G=[["atr","Atrasadas","Resolva primeiro"],["hoje","Para hoje",""],["prox","Pr\u00f3ximas",""]];
 var cnt={atr:0,hoje:0,prox:0};items.forEach(function(i){cnt[i.b]++;});
 var nomeC=n.split(" ")[0].charAt(0)+n.split(" ")[0].slice(1).toLowerCase();
 var resumo=!items.length?"Voc\u00ea n\u00e3o tem tarefas em aberto.":(cnt.atr?"Voc\u00ea tem <b class=\"r\">"+cnt.atr+" tarefa"+(cnt.atr>1?"s":"")+" atrasada"+(cnt.atr>1?"s":"")+"</b>"+(cnt.hoje?" e <b>"+cnt.hoje+" para hoje</b>":"")+".":(cnt.hoje?"Voc\u00ea tem <b>"+cnt.hoje+" tarefa"+(cnt.hoje>1?"s":"")+" para hoje</b>.":"Tudo em dia. Pr\u00f3xima tarefa abaixo."));
 return '<div class="cu2"><header class="cu2-h">'+avHTML(n,"md")+'<div><h1>Ol\u00e1, '+h(nomeC)+'</h1><p>'+resumo+'</p></div><button class="ib" id="cmBack">Trocar pessoa</button></header>'+
  '<div class="cu2-k"><span><b>'+g.ops.length+'</b> Ordens de Produ\u00e7\u00e3o</span><span><b>'+g.os.length+'</b> Ordens de Servi\u00e7o</span><span class="'+(cnt.atr?"r":"")+'"><b>'+cnt.atr+'</b> atrasadas</span><span><b>'+cnt.hoje+'</b> para hoje</span></div>'+
  (items.length?G.map(function(gr){var L=items.filter(function(i){return i.b===gr[0];});if(!L.length)return "";
   return '<section class="cu2-s '+gr[0]+'"><h2>'+gr[1]+' <span>'+L.length+'</span></h2>'+L.map(cuCard).join("")+'</section>';}).join(""):'<div class="empty"><h3>Nada para fazer agora</h3><p>Quando o gestor atribuir uma tarefa, ela aparece aqui.</p></div>')+
  (!S.osOk?'<div class="hint">As Ordens de Servi\u00e7o aparecem quando a tabela de OS estiver ligada em Personalizar.</div>':'')+'</div>';
}
/* ---------- login (usu\u00e1rio e senha) ----------
   Senha guardada como SHA-256("syntech:"+usuario+":"+senha). Controle de acesso da tela,
   n\u00e3o substitui a seguran\u00e7a do Sankhya (os dados v\u00eam com a sess\u00e3o de quem abriu o painel). */
var DEMO_SENHA="1234";
function userOf(n){n=nm(n);var b=String(n).toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g,"").split(/\s+/);return b.length>1?b[0]+"."+b[b.length-1]:b[0];}
function pessoa(n){n=nm(n);return equipeList().filter(function(p){return p.nome===n;})[0]||{nome:n,papel:"colab"};}
function sha(txt){
 if(window.crypto&&crypto.subtle&&window.TextEncoder)return crypto.subtle.digest("SHA-256",new TextEncoder().encode(txt)).then(function(b){return Array.prototype.map.call(new Uint8Array(b),function(x){return ("0"+x.toString(16)).slice(-2);}).join("");});
 var hh=0;for(var i=0;i<txt.length;i++){hh=((hh<<5)-hh+txt.charCodeAt(i))|0;}return Promise.resolve("x"+(hh>>>0).toString(16));
}
function checkLogin(p,usuario,senha){
 var u=(p.usuario||userOf(p.nome)).toLowerCase();
 if(String(usuario||"").trim().toLowerCase()!==u)return Promise.resolve(false);
 if(!p.senha){if(S.demo&&!(C.equipe&&C.equipe.length))return Promise.resolve(senha===DEMO_SENHA);return Promise.resolve(true);}
 return sha("syntech:"+u+":"+senha).then(function(x){return x===p.senha;});
}
function loginModal(nome){
 var p=pessoa(nome),u=p.usuario||userOf(p.nome),semSenha=!p.senha&&!(S.demo&&!(C.equipe&&C.equipe.length));
 var ov=document.createElement("div");ov.className="lg-ov";
 ov.innerHTML='<form class="lg" autocomplete="off">'+avHTML(p.nome,"lg")+'<h3>'+h(p.nome)+'</h3><p>'+(p.papel==="admin"?"Administrador":(p.papel==="gestor"?"Gestor":"Equipe"))+'</p>'+
  '<label>Usu\u00e1rio<input id="lgU" value="'+h(u)+'" autocapitalize="off"></label><label>Senha<input id="lgP" type="password" inputmode="numeric" placeholder="'+(semSenha?"sem senha cadastrada":"Digite sua senha")+'"></label>'+
  '<div class="lg-e" id="lgE"></div><div class="lg-b"><button type="button" class="ib" id="lgX">Cancelar</button><button type="submit" class="ib pri">Entrar</button></div>'+
  (S.demo&&!(C.equipe&&C.equipe.length)?'<div class="lg-d">Demonstra\u00e7\u00e3o: senha <b>'+DEMO_SENHA+'</b> para todos.</div>':'')+(semSenha?'<div class="lg-d">Sem senha cadastrada: pe\u00e7a ao gestor para definir em Personalizar &gt; Equipe.</div>':'')+'</form>';
 document.body.appendChild(ov);var f=ov.querySelector("form");setTimeout(function(){var e=$("lgP");if(e)e.focus();},30);
 function fechar(){ov.remove();}
 ov.addEventListener("click",function(e){if(e.target===ov)fechar();});
 $("lgX").onclick=fechar;
 var tent=0;
 f.onsubmit=function(e){e.preventDefault();checkLogin(p,$("lgU").value,$("lgP").value).then(function(ok){
  if(!ok){tent++;$("lgE").textContent="Usu\u00e1rio ou senha incorretos"+(tent>=3?". Aguarde alguns segundos.":".");$("lgP").value="";if(tent>=3){f.querySelector(".pri").disabled=true;setTimeout(function(){f.querySelector(".pri").disabled=false;tent=0;},10000);}return;}
  fechar();S.cmQ="";
  if(p.papel!=="colab"){S.gestor=p.nome;S.admin=p.papel==="admin";setCm(false,null);toast("Ol\u00e1, "+p.nome.split(" ")[0].charAt(0)+p.nome.split(" ")[0].slice(1).toLowerCase()+". Vis\u00e3o do gestor.");}
  else{S.gestor=null;setCm(true,p.nome);}
 });};
}
/* ---------- integra\u00e7\u00f5es (somente administrador) ---------- */
var INTEG=[
 {id:"snk_int",nome:"Sankhya \u00b7 componente interno",desc:"O Syntech roda dentro do Sankhya como dashboard e consulta o banco com a sess\u00e3o de quem est\u00e1 logado. N\u00e3o precisa de credencial.",campos:[],teste:"snk"},
 {id:"snk_api",nome:"Sankhya \u00b7 API Gateway",desc:"Para usar o Syntech fora do Sankhya (site, TV, celular). Exige um servidor intermedi\u00e1rio para guardar as credenciais e evitar bloqueio do navegador.",campos:[["url","Endere\u00e7o do servidor intermedi\u00e1rio","https://api.suaempresa.com.br/sankhya"],["cliente","Client ID",""],["segredo","Client Secret","",1],["token","X-Token / App Key","",1],["empresa","C\u00f3digo da empresa padr\u00e3o","1"]],teste:"http"},
 {id:"produttivo",nome:"Produttivo",desc:"Cruza as atividades do Produttivo com as Ordens de Servi\u00e7o pelo n\u00famero no t\u00edtulo da atividade.",campos:[["url","Endere\u00e7o da API","https://app.produttivo.com.br/api"],["token","Token de acesso","",1],["padrao","Padr\u00e3o do n\u00famero no t\u00edtulo","(\\d{7})"]],teste:"http"},
 {id:"webhook",nome:"Webhook de avisos",desc:"Envia um aviso (Teams, Slack, WhatsApp via provedor, n8n) quando uma Ordem fica cr\u00edtica ou algu\u00e9m informa \u201cCom problema\u201d.",campos:[["url","URL do webhook",""],["eventos","Eventos","critica,problema"]],teste:"post"},
 {id:"rest",nome:"API REST gen\u00e9rica",desc:"Outro sistema (MES, ERP, planilha publicada) que devolve Ordens em JSON.",campos:[["url","URL de consulta",""],["auth","Cabe\u00e7alho Authorization","",1],["mapa","Mapeamento JSON (campo \u2192 coluna)","numero:OP,status:STATUS,data:DATA"]],teste:"http"}];
function integCfg(id){C.integ=C.integ||{};return C.integ[id]=C.integ[id]||{on:false,v:{},st:"",stT:0};}
function integHTML(){
 return '<div class="hint">Somente <b>administradores</b> veem esta aba. Credenciais ficam salvas neste navegador; em produ\u00e7\u00e3o, guarde-as no servidor intermedi\u00e1rio e informe aqui s\u00f3 o endere\u00e7o dele.</div>'+
  INTEG.map(function(g){var c=integCfg(g.id),st=c.st;
   return '<div class="ig'+(c.on?" on":"")+'"><div class="ig-h"><div><b>'+g.nome+'</b><span class="ig-st '+(st==="ok"?"ok":(st?"er":""))+'">'+(st==="ok"?"Conectado":(st?"Falhou":(c.on?"N\u00e3o testado":"Desligado")))+'</span></div><label class="sw2"><input type="checkbox" data-igon="'+g.id+'"'+(c.on?" checked":"")+'><i></i></label></div>'+
    '<p>'+g.desc+'</p>'+(c.on?'<div class="ig-f">'+g.campos.map(function(f){var v=c.v[f[0]]||"";return '<label>'+f[1]+'<input data-igf="'+g.id+'.'+f[0]+'" type="'+(f[3]?"password":"text")+'" value="'+h(v)+'" placeholder="'+h(f[2])+'" autocomplete="off"></label>';}).join("")+'</div>'+
    '<div class="ig-b"><button class="ib pri" data-igt="'+g.id+'">Testar conex\u00e3o</button>'+(st&&st!=="ok"?'<span class="ig-e">'+h(st)+'</span>':'')+(c.stT?'<span class="ig-t">\u00daltimo teste: '+new Date(c.stT).toLocaleString("pt-BR",{day:"2-digit",month:"2-digit",hour:"2-digit",minute:"2-digit"})+'</span>':'')+'</div>':'')+'</div>';}).join("");
}
function integTest(id){
 var g=INTEG.filter(function(x){return x.id===id;})[0],c=integCfg(id),v=c.v;
 function fim(st){c.st=st;c.stT=Date.now();saveCfg();renderCfg();toast(st==="ok"?g.nome+": conectado":g.nome+": falhou");}
 if(g.teste==="snk"){if(!HAS_SNK){fim("S\u00f3 funciona com o painel aberto dentro do Sankhya.");return;}q("SELECT 1 OK FROM DUAL").then(function(){fim("ok");}).catch(function(e){fim(e.message);});return;}
 if(!v.url||!/^https:\/\//.test(v.url)){fim("Informe um endere\u00e7o come\u00e7ando com https://");return;}
 var hd={};if(v.token)hd["X-Token"]=v.token;if(v.auth)hd["Authorization"]=v.auth;if(id==="produttivo"&&v.token)hd["Authorization"]="Bearer "+v.token;
 var ctl=window.AbortController?new AbortController():null;var to=setTimeout(function(){if(ctl)ctl.abort();},10000);
 fetch(v.url,{method:g.teste==="post"?"POST":"GET",headers:g.teste==="post"?{"Content-Type":"application/json"}:hd,body:g.teste==="post"?JSON.stringify({origem:"Syntech",evento:"teste",quando:new Date().toISOString()}):undefined,signal:ctl?ctl.signal:undefined})
  .then(function(rs){clearTimeout(to);fim(rs.ok?"ok":"Resposta "+rs.status+" "+rs.statusText);})
  .catch(function(e){clearTimeout(to);fim(e.name==="AbortError"?"Sem resposta em 10 s":"Bloqueado ou inacess\u00edvel (rede/CORS). Use um servidor intermedi\u00e1rio.");});
}
function podeConfigurar(){return !!S.gestor||!equipeList().some(function(p){return p.papel!=="colab";});}
function ehAdmin(){return !!S.admin||!equipeList().some(function(p){return p.papel==="admin";});}
function setCm(on,who){S.cm=on;S.cmWho=who||null;closeDr();render();kiosk();}
function kiosk(){clearTimeout(S.kT);var lim=S.gestor?Math.max(C.kioskSec,600):C.kioskSec;if(((S.cm&&S.cmWho)||S.gestor)&&lim>0)S.kT=setTimeout(function(){S.gestor=null;setCm(true,null);toast("Sess\u00e3o encerrada por inatividade");},lim*1000);}
["click","keydown","touchstart","mousemove"].forEach(function(ev){document.addEventListener(ev,function(){if((S.cm&&S.cmWho)||S.gestor)kiosk();},{passive:true});});
function vKanban(rows){
 var act=Object.keys(S.fSt).filter(function(k){return S.fSt[k];});
 if(act.length===1)return vFocus(act[0],rows.filter(function(r){return String(r.STATUS==null?"":r.STATUS)===act[0];}));
 var by={};rows.forEach(function(r){var k=String(r.STATUS==null?"":r.STATUS);(by[k]=by[k]||[]).push(r);});
 var cols=stList().filter(function(k){return !C.statuses[k].hidden;});
 if(!cols.length)return emptyHTML();
 return '<div class="kb">'+cols.map(function(k){
  var s=C.statuses[k],list=(by[k]||[]).slice();
  if(s.final&&C.hideFinalDays>0)list=list.filter(function(r){return r._age<=C.hideFinalDays;});
  list.sort(function(a,b){return s.final?(b.DATA>a.DATA?1:-1):(b._age-a._age);});
  var all=(by[k]||[]),sum=all.reduce(function(a,r){return a+num(r.CUSTO);},0),lim=S["lim_"+k]||C.kanbanLimit;
  var mn=S.colMin[k];
  return '<section class="col'+(mn?" min":"")+'" style="--sc:'+s.color+'"><div class="ch" data-col="'+h(k)+'" title="Clique para recolher/expandir"><span class="bar"></span><span class="cn">'+h(s.label)+'</span><span class="ct">'+all.length+'</span></div>'+
   '<div class="cb"><span class="cm" style="padding:0 2px">'+($$()?fRk(sum)+' \u00b7 ':'')+(s.final&&C.hideFinalDays>0?'\u00faltimos '+C.hideFinalDays+' d':'mais antigas primeiro')+'</span>'+
   list.slice(0,lim).map(cardHTML).join("")+(list.length>lim?'<button class="more" data-more="'+h(k)+'">+ '+(list.length-lim)+' Ordens de Produ\u00e7\u00e3o</button>':"")+(list.length?"":'<div class="cm" style="text-align:center;padding:18px 0">Nenhuma Ordem de Produ\u00e7\u00e3o</div>')+'</div></section>';
 }).join("")+'</div>';
}
function cellVal(r,k){switch(k){case "op":return r.OP;case "status":return stI(r.STATUS).label;case "data":return r.DATA;case "idade":return r._age;case "codprod":return r.CODPROD;case "descrprod":return r.DESCRPROD;case "qtd":return num(r.QTD);case "nomeparc":return r.NOMEPARC;case "custo":return num(r.CUSTO);case "vlrserv":return num(r.VLRSERV);case "nomefantasia":return r.NOMEFANTASIA;case "obs":return r.OBS;case "nuorc":return r.NUORC;case "nusol":return r.NUSOL;case "nuos":return r.NUOS;case "nomeusu":return r.NOMEUSU;case "dhinc":return r.DHINC;case "itens":return num(r.ITENS);}return "";}
function cellHTML(r,k){var v=cellVal(r,k);
 if(k==="status"){return '<span class="st" style="--sc:'+stI(r.STATUS).color+'">'+h(v)+'</span>';}
 if(k==="data")return fD(v);if(k==="dhinc")return v?fD(v)+" "+String(v).slice(11):"";
 if(k==="custo"||k==="vlrserv")return v?fR(v):"";
 if(k==="idade"){var a=ageCls(r);return isFinal(r)?'<span style="color:var(--mu)">'+v+'</span>':'<span class="age '+a+'" style="margin:0">'+v+'</span>';}
 if(k==="op")return '<b>'+h(v)+'</b>';
 return h(v);}
function sortRows(rows){var k=S.sort[0],d=S.sort[1];return rows.slice().sort(function(a,b){var x=cellVal(a,k),y=cellVal(b,k);if(x==null)x="";if(y==null)y="";if(typeof x==="number"||typeof y==="number"){x=num(x);y=num(y);}return x>y?d:(x<y?-d:0);});}
function vGrade(rows){
 if(!rows.length)return emptyHTML();
 var cols=C.cols.filter(function(c){return c[1]&&($$()||(c[0]!=="custo"&&c[0]!=="vlrserv"));}).map(function(c){return c[0];});
 var sr=sortRows(rows),lim=S.gridLimit;
 var tot=rows.reduce(function(a,r){return a+num(r.CUSTO);},0);
 return '<div class="gw"><table class="g"><thead><tr>'+cols.map(function(k){var d=COLDEF[k];return '<th class="'+d[1]+(S.sort[0]===k?" s":"")+'" data-sort="'+k+'">'+d[0]+(S.sort[0]===k?(S.sort[1]>0?" \u25b2":" \u25bc"):"")+'</th>';}).join("")+'</tr></thead><tbody>'+
  sr.slice(0,lim).map(function(r){return '<tr data-op="'+h(r.OP)+'">'+cols.map(function(k){return '<td class="'+COLDEF[k][1]+'">'+cellHTML(r,k)+'</td>';}).join("")+'</tr>';}).join("")+
  '</tbody></table>'+(sr.length>lim?'<div style="padding:12px;text-align:center"><button class="more" id="gMore">Mostrar mais ('+fN(sr.length-lim)+' restantes)</button></div>':"")+
  '<div style="padding:8px 12px;color:var(--mu);font-size:.85em;position:sticky;left:0">'+fN(rows.length)+' Ordens de Produ\u00e7\u00e3o'+($$()?' \u00b7 custo total '+fR(tot):'')+' \u00b7 clique no cabe\u00e7alho para ordenar \u00b7 colunas em Personalizar &gt; Grade</div></div>';
}
function fDias(n){n=Math.abs(n||0);return n===0?"hoje":(n===1?"1 dia":n+" dias");}
function sitPrazo(r){var p=prazoOP(r);if(p.fim)return {k:p.cancel?"cx":"ok",p:p};return {k:p.rest<0?"atras":(p.rest<=3?"risco":"noprazo"),p:p};}
var SITP={noprazo:["No prazo","#16A34A"],risco:["Vence em at\u00e9 3 dias","#D97706"],atras:["Atrasada","#DD0021"],ok:["Conclu\u00edda","#1F1F22"],cx:["Cancelada","#8A847D"]};
function sitBadge(sp){var p=sp.p,t;
 if(sp.k==="atras")t="Atrasada h\u00e1 "+fDias(-p.rest);else if(sp.k==="risco")t=p.rest===0?"Vence hoje":"Vence em "+fDias(p.rest);else if(sp.k==="noprazo")t="Faltam "+fDias(p.rest);else t=SITP[sp.k][0];
 return '<span class="sb sb-'+sp.k+'">'+t+'</span>';}
function sugResp(){var L=collabs().filter(function(g){return g.papel==="colab";});if(!L.length)return "";L.sort(function(a,b){return (a.ops.length+a.os.length)-(b.ops.length+b.os.length)||a.late-b.late;});return L[0].n;}
function nomeCurto(n){var p=nm(n).split(/\s+/);return p.length>1?p[0].charAt(0)+p[0].slice(1).toLowerCase()+" "+p[p.length-1].charAt(0)+".":p[0].charAt(0)+p[0].slice(1).toLowerCase();}
function vPainel(rows){
 if(!rows.length)return emptyHTML();
 var hoje=iso(today0()),ab=[],fin=[];
 rows.forEach(function(r){var sp=sitPrazo(r);r._sp=sp;(sp.p.fim?fin:ab).push(r);});
 var B={noprazo:[],risco:[],atras:[]};ab.forEach(function(r){B[r._sp.k].push(r);});
 var lim30=addD(hoje,-30),c30=fin.filter(function(r){return r._sp.k==="ok"&&String(r._sp.p.dt||"")>=lim30;});
 var semR=ab.filter(function(r){return !r._resp;}),vHoje=ab.filter(function(r){return r._sp.p.rest===0;});
 var maxAt=B.atras.reduce(function(a,r){return Math.max(a,-r._sp.p.rest);},0);
 var osAb=0;if(S.osOk)rows.forEach(function(r){var o=osOf(r.NUOS);if(o&&!osFechada(o))osAb++;});
 var pct=function(n){return ab.length?Math.round(n*100/ab.length):0;};
 /* frase do dia */
 var h0=new Date().getHours(),sau=h0<12?"Bom dia":(h0<18?"Boa tarde":"Boa noite"),quem=S.gestor?", "+nomeCurto(S.gestor).split(" ")[0]:"";
 var fr=[];fr.push('<b>'+ab.length+'</b> '+(ab.length===1?"ordem em andamento":"ordens em andamento"));
 if(B.atras.length)fr.push('<b class="t-at">'+B.atras.length+' atrasada'+(B.atras.length>1?"s":"")+'</b>');
 if(vHoje.length)fr.push('<b class="t-ri">'+vHoje.length+' vence'+(vHoje.length>1?"m":"")+' hoje</b>');
 if(semR.length)fr.push('<b>'+semR.length+'</b> sem respons\u00e1vel');
 if(osAb)fr.push('<b>'+osAb+'</b> Ordem'+(osAb>1?"s":"")+' de Servi\u00e7o aberta'+(osAb>1?"s":""));
 var frase=fr.length>1?fr.slice(0,-1).join(", ")+" e "+fr[fr.length-1]:fr[0];
 var dataH=new Date().toLocaleDateString("pt-BR",{weekday:"long",day:"numeric",month:"long"});dataH=dataH.charAt(0).toUpperCase()+dataH.slice(1);
 var head='<section class="vg-h"><div><div class="vg-d">'+h(dataH)+'</div><h2>'+sau+quem+'.</h2><p>Hoje h\u00e1 '+frase+'.</p></div>'+
  (semR.length&&S.gestor?'<button class="ib pri" data-fxg="semresp">Distribuir '+semR.length+' sem respons\u00e1vel</button>':'')+'</section>';
 /* situa\u00e7\u00e3o */
 var tile=function(k,n,sub,fx){var c=SITP[k];return '<button class="vg-t" data-fxg="'+fx+'" style="--c:'+c[1]+'"><span class="vg-tl">'+({noprazo:"No prazo",risco:"Vencem em at\u00e9 3 dias",atras:"Atrasadas"}[k]||c[0])+'</span><span class="vg-tn">'+n+'</span><span class="vg-ts">'+sub+'</span></button>';};
 var sit='<section class="vg-s">'+
  tile("noprazo",B.noprazo.length,pct(B.noprazo.length)+"% das ordens em andamento","noprazo")+
  tile("risco",B.risco.length,vHoje.length?vHoje.length+" vence"+(vHoje.length>1?"m":"")+" hoje":"nenhuma vence hoje","risco")+
  tile("atras",B.atras.length,B.atras.length?"maior atraso: "+fDias(maxAt):"nenhuma atrasada","atras")+
  '<button class="vg-t" data-fxg="done" style="--c:#1F1F22"><span class="vg-tl">Conclu\u00eddas</span><span class="vg-tn">'+c30.length+'</span><span class="vg-ts">nos \u00faltimos 30 dias</span></button></section>';
 /* etapas */
 var sts=stList().filter(function(k){return !C.statuses[k].hidden&&!C.statuses[k].final;});
 var by={};ab.forEach(function(r){var k=String(r.STATUS==null?"":r.STATUS);(by[k]=by[k]||[]).push(r);});
 var tot=Math.max(1,ab.length);
 var bar='<div class="et-bar">'+sts.map(function(k){var n=(by[k]||[]).length;return n?'<i style="flex:'+n+';background:'+C.statuses[k].color+'" title="'+h(C.statuses[k].label)+': '+n+'"></i>':'';}).join("")+'</div>';
 var et=sts.map(function(k){var s=C.statuses[k],l=by[k]||[],at=l.filter(function(r){return r._sp.k==="atras";}).length,avg=l.length?l.reduce(function(a,r){return a+r._age;},0)/l.length:0;
  var nm1=s.label.charAt(0)+s.label.slice(1).toLowerCase();
  return '<button class="et-i" data-goe="'+h(k)+'" title="Abrir no Kanban"><span class="et-c" style="background:'+s.color+'"></span><span class="et-n">'+h(nm1)+'</span><span class="et-q">'+l.length+'</span><span class="et-p">'+Math.round(l.length*100/tot)+'%</span><span class="et-m">'+(l.length?(at?'<em>'+at+' atrasada'+(at>1?"s":"")+'</em> \u00b7 ':'')+'m\u00e9dia '+fN(avg)+' dias':'vazia')+'</span></button>';}).join("");
 var etapas='<section class="box vg-et"><div class="bh"><h3>Onde est\u00e3o as ordens</h3><span class="bh-s">'+ab.length+' em andamento, por etapa</span></div>'+bar+'<div class="et-l">'+et+'</div></section>';
 /* aten\u00e7\u00e3o */
 var tab=S.pTab||"atras",sug=S.gestor?sugResp():"";
 var lists={atras:B.atras.slice().sort(function(a,b){return a._sp.p.rest-b._sp.p.rest;}),risco:B.risco.slice().sort(function(a,b){return a._sp.p.rest-b._sp.p.rest;}),semresp:semR.slice().sort(function(a,b){return a._sp.p.rest-b._sp.p.rest;}),semup:ab.filter(semAtualizacao).sort(function(a,b){var ua=updLast((a._tipo==="OS"?"os:":"op:")+a.OP),ub=updLast((b._tipo==="OS"?"os:":"op:")+b.OP);return (ua?ua.t:0)-(ub?ub.t:0);})};
 var T=[["atras","Atrasadas"],["risco","Vencendo"],["semresp","Sem respons\u00e1vel"],["semup","Sem atualiza\u00e7\u00e3o"]];
 var L=lists[tab],lim=S.pLim||8;
 var item=function(r){var s=stI(r.STATUS),stl=s.label.charAt(0)+s.label.slice(1).toLowerCase();
  return '<div class="ai" data-op="'+h(r.OP)+'" tabindex="0"><span class="ai-bar" style="background:'+SITP[r._sp.k][1]+'"></span><div class="ai-m"><div class="ai-k">'+(r._tipo==="OS"?"Ordem de Servi\u00e7o":"Ordem de Produ\u00e7\u00e3o")+' n\u00ba '+h(r.OP)+'<span class="ai-st"><i style="background:'+s.color+'"></i>'+h(stl)+'</span></div><div class="ai-t">'+h(r.DESCRPROD||"Sem descri\u00e7\u00e3o")+'</div><div class="ai-x">'+(r.NOMEPARC?h(r.NOMEPARC):"")+(r._obra?' \u00b7 Obra '+h(r._obra):'')+'</div>'+(function(){var u=updLast((r._tipo==="OS"?"os:":"op:")+r.OP);if(!u)return '<div class="ai-u nd">Nenhuma situa\u00e7\u00e3o informada</div>';var d=sitDef(u.sit);return '<div class="ai-u" style="--uc:'+d[2]+'"><i></i>'+h(d[1])+(u.obs?' \u2014 '+h(u.obs):'')+' <em>'+quando(u.t)+'</em></div>';})()+'</div>'+
   '<div class="ai-r">'+sitBadge(r._sp)+'<div class="ai-w">'+(r._resp?avHTML(r._resp,"xs")+'<span>'+h(nomeCurto(r._resp))+'</span>':(sug?'<button class="sug" data-sug="'+h(r.OP)+'" data-who="'+h(sug)+'" title="Colaborador com menos ordens em aberto">Atribuir a '+h(nomeCurto(sug))+'</button>':'<span class="nd">Sem respons\u00e1vel</span>'))+'</div></div></div>';};
 var aten='<section class="box vg-at"><div class="bh"><h3>Precisa de aten\u00e7\u00e3o</h3><div class="seg-t">'+T.map(function(t){return '<button data-ptab="'+t[0]+'" class="'+(tab===t[0]?"on":"")+'">'+t[1]+' <b>'+lists[t[0]].length+'</b></button>';}).join("")+'</div></div>'+
  (L.length?'<div class="ai-l">'+L.slice(0,lim).map(item).join("")+'</div>'+(L.length>lim?'<button class="more" data-pmore="1">Mostrar mais '+Math.min(8,L.length-lim)+' de '+(L.length-lim)+' restantes</button>':''):'<div class="vg-ok">'+(tab==="atras"?"Nenhuma ordem atrasada.":tab==="risco"?"Nenhuma ordem vencendo nos pr\u00f3ximos 3 dias.":(tab==="semup"?"Todas as ordens foram atualizadas nos \u00faltimos 2 dias.":"Todas as ordens t\u00eam respons\u00e1vel."))+'</div>')+'</section>';
 /* equipe */
 var G=collabs().filter(function(g){return g.papel==="colab";}).sort(function(a,b){return (b.ops.length+b.os.length)-(a.ops.length+a.os.length);});
 var gm=Math.max.apply(null,G.map(function(g){return g.ops.length+g.os.length;}).concat([1])),med=G.length?G.reduce(function(a,g){return a+g.ops.length+g.os.length;},0)/G.length:0;
 var eq='<section class="box vg-eq"><div class="bh"><h3>Carga da equipe</h3><span class="bh-s">m\u00e9dia de '+fN(med,1)+' por pessoa</span></div><div class="eq2">'+(G.length?G.slice(0,S.eqAll?99:9).map(function(g){var t=g.ops.length+g.os.length,cl=t>med*1.5&&t>=3?"hi":(t===0?"lo":"");
   return '<div class="eq2-r '+cl+'">'+avHTML(g.n,"xs")+'<span class="eq2-n" title="'+h(g.n)+'">'+h(nomeCurto(g.n))+'</span><span class="eq2-b"><i style="width:'+(t*100/gm)+'%"></i></span><span class="eq2-v">'+t+'</span><span class="eq2-l">'+(g.late?g.late+' vencida'+(g.late>1?"s":""):(t?'em dia':'livre'))+'</span></div>';}).join(""):'<div class="vg-ok">Cadastre a equipe em Personalizar.</div>')+'</div>'+(G.length>9?'<button class="more" data-eqall="1">'+(S.eqAll?"Mostrar menos":"Ver todos ("+G.length+")")+'</button>':'')+'</section>';
 /* entradas x conclus\u00f5es */
 var t=today0(),ms=[];for(var i=11;i>=0;i--){var d=new Date(t.getFullYear(),t.getMonth()-i,1);ms.push({k:d.getFullYear()+"-"+("0"+(d.getMonth()+1)).slice(-2),l:d.toLocaleDateString("pt-BR",{month:"short"}).replace(".",""),e:0,c:0});}
 var mi={};ms.forEach(function(m,i){mi[m.k]=i;});
 rows.forEach(function(r){var k=String(r.DATA||"").slice(0,7);if(mi[k]!=null)ms[mi[k]].e++;if(r._sp.k==="ok"){var k2=String(r._sp.p.dt||"").slice(0,7);if(mi[k2]!=null)ms[mi[k2]].c++;}});
 var mx=Math.max.apply(null,ms.map(function(m){return Math.max(m.e,m.c);}).concat([1])),W=720,H=150,bw=W/12;
 var svg='<svg class="vg-ch" viewBox="0 0 '+W+' '+(H+20)+'" role="img" aria-label="Entradas e conclus\u00f5es por m\u00eas">'+[0,.5,1].map(function(p){var y=H-p*H*.92;return '<line x1="0" x2="'+W+'" y1="'+y+'" y2="'+y+'" stroke="var(--ln)"/>';}).join("")+
  ms.map(function(m,i){var x=i*bw+bw*.18,w=bw*.3,he=m.e/mx*H*.92,hc=m.c/mx*H*.92;return '<g><title>'+m.l+': '+m.e+' entraram, '+m.c+' conclu\u00eddas</title><rect x="'+x+'" y="'+(H-he)+'" width="'+w+'" height="'+he+'" rx="2" fill="var(--acc)"/><rect x="'+(x+w+2)+'" y="'+(H-hc)+'" width="'+w+'" height="'+hc+'" rx="2" fill="#3F3D3A"/><text x="'+(i*bw+bw/2)+'" y="'+(H+15)+'" text-anchor="middle" font-size="11" fill="var(--mu)">'+m.l+'</text></g>';}).join("")+'</svg>';
 var em=ms[11],saldo=em.e-em.c;
 var ch='<section class="box vg-ec"><div class="bh"><h3>Entradas x conclus\u00f5es</h3><span class="lg2"><i style="background:var(--acc)"></i>entraram <i style="background:#3F3D3A"></i>conclu\u00eddas</span></div><p class="vg-n">Neste m\u00eas: '+em.e+' entraram e '+em.c+' foram conclu\u00eddas'+(saldo>0?' \u2014 a fila cresceu '+saldo+'.':(saldo<0?' \u2014 a fila diminuiu '+(-saldo)+'.':'.'))+'</p>'+svg+'</section>';
 /* tempo por processo */
 var tm=tempoMedio(rows),tmx=Math.max.apply(null,tm.map(function(x){return x.v||0;}).concat([1])),gar=tm.reduce(function(a,x){return (x.v||0)>(a?a.v||0:0)?x:a;},null);
 var tp='<section class="box"><div class="bh"><h3>Tempo entre etapas</h3><span class="bh-s">m\u00e9dia em dias</span></div>'+tm.map(function(x){return '<div class="hb2'+(x===gar?" gar":"")+'"><span class="t">'+h(x.t)+'</span><span class="b"><i style="width:'+((x.v||0)*100/tmx)+'%"></i></span><span class="v">'+(x.v==null?"-":fN(x.v,1))+'</span></div>';}).join("")+(gar&&gar.v?'<p class="vg-n">Maior espera: <b>'+h(gar.t)+'</b>.</p>':'')+'</section>';
 /* produtos e clientes */
 var pa={};rows.forEach(function(r){var k=r.CODPROD;if(!pa[k])pa[k]={n:0,d:r.DESCRPROD};pa[k].n++;});
 var top=Object.keys(pa).map(function(k){return {k:k,n:pa[k].n,d:pa[k].d};}).sort(function(a,b){return b.n-a.n;}).slice(0,6),pm=top.length?top[0].n:1;
 var pc={};ab.forEach(function(r){var k=r.NOMEPARC||"(sem cliente)";pc[k]=(pc[k]||0)+1;});
 var tc=Object.keys(pc).map(function(k){return {k:k,n:pc[k]};}).sort(function(a,b){return b.n-a.n;}).slice(0,6),cm=tc.length?tc[0].n:1;
 var hb=function(lbl,n,m,ti){return '<div class="hb2"><span class="t" title="'+h(ti||lbl)+'">'+h(lbl)+'</span><span class="b"><i style="width:'+(n*100/m)+'%"></i></span><span class="v">'+n+'</span></div>';};
 var prd='<section class="box"><div class="bh"><h3>Produtos mais montados</h3><span class="bh-s">no per\u00edodo</span></div>'+top.map(function(x){return hb(x.d||x.k,x.n,pm,x.k+" \u00b7 "+x.d);}).join("")+'</section>';
 var cli='<section class="box"><div class="bh"><h3>Clientes com mais ordens abertas</h3></div>'+(tc.length?tc.map(function(x){return hb(x.k,x.n,cm);}).join(""):'<div class="vg-ok">Nenhuma ordem em andamento.</div>')+'</section>';
 return '<div class="vg">'+head+sit+'<div class="vg-g1">'+aten+'<div class="vg-c">'+etapas+eq+'</div></div><div class="vg-g2">'+ch+tp+'</div><div class="vg-g3">'+prd+cli+'</div></div>';
}
function emptyHTML(err){
 if(err)return '<div class="empty">'+ic("alert")+'<h3>Erro ao consultar</h3><p>'+h(err.message||err)+'</p><p>Revise o mapeamento em <b>Personalizar &gt; Fonte de dados</b>.</p></div>';
 if(HAS_SNK&&!mapOk())return '<div class="empty">'+ic("db")+'<h3>Configure a fonte de dados</h3><p>Informe a tabela da tela <b>Montagem de Quadros/Kits</b> e os campos. O assistente encontra e mapeia automaticamente pelo dicion\u00e1rio de dados.</p><button class="ib pri" id="goMap">Abrir assistente</button></div>';
 if(S.loading)return '<div class="empty"><h3>Carregando Ordens de Produ\u00e7\u00e3o...</h3></div>';
 return '<div class="empty">'+ic("srch")+'<h3>Nenhuma Ordem de Produ\u00e7\u00e3o encontrada</h3><p>Ajuste o per\u00edodo, os status ou a busca.</p></div>';
}
function render(err){
 applyTheme();document.documentElement.classList.toggle("cm",S.cm);document.documentElement.setAttribute("data-view",C.view);renderTop();if(S.cm){$("main").scrollTop=0;}renderFilters();
 var rows=filtered();renderKpis(rows);
 var m=$("main");
 if(err){m.innerHTML=emptyHTML(err);return;}
 if(S.cm){m.innerHTML=S.cmWho?vColabUser(S.cmWho):vColabHome();return;}
 m.innerHTML=C.view==="grade"?vGrade(rows):(C.view==="painel"?vPainel(rows):(C.view==="andamento"?vAndamento(rows):(C.view==="maquinas"?vMaquinas():C.view==="calendario"?vCalendario(rows):vKanban(rows))));
}

/* ---------- detalhe da OP ---------- */
function fromObs(obs,re){var m=String(obs||"").match(re);return m?m[1].replace(/\s+$/,"").trim():"";}
function prepRow(r){r=up(r);
 r._resp=r.RESPNOME||r.RESP||"";r._respObs=false;
 if(!r._resp){var x=fromObs(r.OBS,/(?:CAT-|VENDEDOR:\s*|VEND[.:]\s*|PED\.VERBAL:\s*)([A-Z\u00c0-\u00dc]+)/i)||fromObs(r.OBS,/^([A-Z\u00c0-\u00dc]{3,})\s*\/\//);if(x){r._resp=x;r._respObs=true;}}
 r._obra=r.OBRA||"";r._obraObs=false;
 if(!r._obra){var o=fromObs(r.OBS,/OBRA[:\s]+([^/]+)/i)||fromObs(r.OBS,/CLIENTE[:\s]+([^/]+)/i);if(o){r._obra=o;r._obraObs=true;}}
r._age=daysSince(r.DATA);r._s=norm([r.OP,r.CODPROD,r.DESCRPROD,r.NOMEPARC,r.OBS,r.NUOS,r.NUORC,r.NOMEUSU,r._resp,r._obra].join(" "));return r;}
function findOP(op){
 op=String(op).replace(/\D/g,"");if(!op)return;
 if(S.rows.some(function(x){return String(x.OP)===op;})){openOP(op);return;}
 if(S.demo||!mapOk()){toast("Ordem de Produ\u00e7\u00e3o "+op+" n\u00e3o encontrada no per\u00edodo carregado");return;}
 loadBar(30);q(buildCabSQL(op)).then(function(rs){loadBar(100);if(!rs.length){toast("Ordem de Produ\u00e7\u00e3o "+op+" n\u00e3o existe");return;}var r=prepRow(rs[0]);r._fora=true;S.extra=r;openOP(op);}).catch(function(e){loadBar(100);toast("Erro: "+e.message);});
}
function openOP(op){S.drOP=op;
 var r=S.rows.filter(function(x){return String(x.OP)===String(op);})[0]||(S.extra&&String(S.extra.OP)===String(op)?S.extra:null);if(!r)return;
 var s=stI(r.STATUS),dr=$("dr");
 var sts=stList().filter(function(k){return !C.statuses[k].hidden&&!/cancel/.test(norm(C.statuses[k].label));}),cur=sts.indexOf(String(r.STATUS));
 var F=[["Status",'<span class="st" style="--sc:'+s.color+'">'+h(s.label)+'</span>'],["Data",fD(r.DATA)+' <span style="color:var(--mu)">('+r._age+' d)</span>'],["Empresa",h((r.CODEMP!=null?r.CODEMP+" - ":"")+(r.NOMEFANTASIA||""))],["Parceiro",h((r.CODPARC!=null?r.CODPARC+" - ":"")+(r.NOMEPARC||""))],
  ["Prazo estimado",prazoHTML(r,true)],
  ["Respons\u00e1vel atual",r._resp?h(r._resp)+(r._respObs?' <span style="color:var(--mu)">(da observa\u00e7\u00e3o)</span>':""):"n\u00e3o definido"],["Obra",r._obra?h(r._obra)+(r._obraObs?' <span style="color:var(--mu)">(da observa\u00e7\u00e3o)</span>':""):"n\u00e3o informada"],
  ['Quantidade',fN(r.QTD)]].concat($$()?[["Custo total",r.CUSTO!=null?fR(r.CUSTO):"-"],["Valor servi\u00e7o",r.VLRSERV!=null?fR(r.VLRSERV):"-"]]:[]).concat([["Usu\u00e1rio inclus\u00e3o",h((r.CODUSU!=null?r.CODUSU+" - ":"")+(r.NOMEUSU||""))],["Inclus\u00e3o",r.DHINC?fD(r.DHINC)+" "+h(String(r.DHINC).slice(11)):"-"]]);
 dr.innerHTML='<div class="dh" style="--sc:'+s.color+'"><div><div style="color:var(--mu);font-size:.8em">Ordem de produ\u00e7\u00e3o</div><h2>Ordem de Produ\u00e7\u00e3o '+h(r.OP)+'</h2></div><span class="age '+ageCls(r)+'" style="margin-left:6px">'+(isFinal(r)?"finalizada":r._age+" dias")+'</span><div class="sp"></div>'+
  '<button class="ib" id="dCopy" title="Copiar n\u00famero">'+ic("copy")+'</button>'+(C.resourceId&&HAS_SNK?'<button class="ib pri" id="dOpen">'+ic("ext")+'Abrir no Sankhya</button>':"")+'<button class="ib" id="dClose">'+ic("x")+'</button></div>'+
  '<div class="db"><div style="font-size:1.1em;font-weight:700;margin-bottom:4px">'+h(r.DESCRPROD||"")+'</div><div style="color:var(--mu);margin-bottom:12px">C\u00f3digo do produto acabado '+h(r.CODPROD)+'</div>'+
  (!S.cm?'<div class="asg"><div><div class="l">Respons\u00e1vel pela Ordem de Produ\u00e7\u00e3o</div><b>'+(r._resp?h(r._resp):'<i class="nd">ningu\u00e9m atribu\u00eddo</i>')+'</b></div><div class="sp"></div><select id="asgWho">'+equipeOpts(r._resp)+'</select><button class="ib pri" id="asgGo" data-aop="'+h(r.OP)+'">Atribuir</button></div>':'')+
  '<div class="sec">Situa\u00e7\u00e3o do servi\u00e7o</div><div class="up-d">'+updHist(ukey(r))+'<button class="ib pri" data-upd="'+h(ukey(r))+'" data-ut="'+(r._tipo==="OS"?"Ordem de Servi\u00e7o ":"Ordem de Produ\u00e7\u00e3o ")+h(r.OP)+'">Informar situa\u00e7\u00e3o</button></div>'+
  (osOf(r.NUOS)?'<div class="l2">Ordem de Servi\u00e7o '+h(r.NUOS)+'</div><div class="up-d">'+updHist("os:"+r.NUOS)+'<button class="ib" data-upd="os:'+h(r.NUOS)+'" data-ut="Ordem de Servi\u00e7o '+h(r.NUOS)+'">Informar situa\u00e7\u00e3o da OS</button></div>':'')+
  '<div class="sec">M\u00e1quinas e pe\u00e7as</div><div class="up-d">'+(mqChips(r,true)||'<div class="up-n">Nenhuma m\u00e1quina vinculada.</div>')+
   (!S.cm?'<details class="vq"><summary>Vincular m\u00e1quinas</summary><div class="no-m">'+REG.maq.map(function(m){return '<label><input type="checkbox" data-vq="'+h(m.tag)+'" data-vop="'+h(r.OP)+'"'+(maqDaOP(r).indexOf(m.tag)>=0?" checked":"")+'> '+h(m.tag)+' \u00b7 '+h(m.nome)+'</label>';}).join("")+'</div></details>':'')+
   ((REG.pop[String(r.OP)]||[]).length?'<div class="no-pl">'+REG.pop[String(r.OP)].map(function(p){return '<span>'+h(p.cod)+' \u00b7 '+h(p.desc)+' <b>\u00d7'+p.q+'</b></span>';}).join("")+'</div>':'')+'</div>'+
  planHTML(r)+
  fluxoHTML(r,s,sts,cur)+
  '<div class="sec">Cabe\u00e7alho</div><div class="fg">'+F.map(function(f){return '<div class="fd"><div class="l">'+f[0]+'</div><div class="v">'+f[1]+'</div></div>';}).join("")+(r.OBS?'<div class="fd" style="grid-column:1/-1"><div class="l">Observa\u00e7\u00e3o</div><div class="v" style="white-space:normal">'+h(r.OBS)+'</div></div>':"")+'</div>'+
  '<div class="sec">Itens (mat\u00e9ria-prima)</div><div id="dItens"><div class="hint">Carregando itens...</div></div></div>';
 $("ov").classList.add("on");dr.classList.add("on");
 $("dClose").onclick=closeDr;
 loadNotas(r);
 $("dCopy").onclick=function(){try{navigator.clipboard.writeText(String(r.OP));toast("Ordem de Produ\u00e7\u00e3o "+r.OP+" copiada");}catch(e){}};
 if($("dOpen"))$("dOpen").onclick=function(){try{var pk={};pk[M("cab","op")]=r.OP;window.openApp(C.resourceId,pk);}catch(e){toast("openApp indispon\u00edvel: "+e.message);}};
 var pr;
 if(S.demo)pr=Promise.resolve(demoItems(r));
 else if(!iteOk()){$("dItens").innerHTML='<div class="hint">Mapeie a tabela de itens em Personalizar &gt; Fonte de dados para ver a mat\u00e9ria-prima.</div>';return;}
 else pr=q(buildIteSQL(r.OP)).then(function(x){return x.map(up);});
 pr.then(function(it){
  var tot=it.reduce(function(a,x){return a+num(x.VLRTOT);},0);
  $("dItens").innerHTML=it.length?'<div class="gw" style="max-height:none"><table class="g it"><thead><tr><th class="n">Seq</th><th class="n">C\u00f3digo da mat\u00e9ria-prima</th><th>Descri\u00e7\u00e3o</th><th class="n">Quantidade Unit</th><th class="n">Quantidade Total</th><th>Un</th>'+($$()?'<th class="n">Custo Unit.</th><th class="n">Custo Total</th>':'')+'<th>Local</th></tr></thead><tbody>'+
   it.map(function(x){return '<tr style="cursor:default"><td class="n">'+h(x.SEQ)+'</td><td class="n">'+h(x.CODPROD)+'</td><td title="'+h(x.DESCRPROD)+'">'+h(x.DESCRPROD)+'</td><td class="n">'+fN(x.QTDUNIT,2)+'</td><td class="n">'+fN(x.QTDTOT,2)+'</td><td>'+h(x.CODVOL||"")+'</td>'+($$()?'<td class="n">'+fN(x.VLRUNIT,2)+'</td><td class="n"><b>'+fN(x.VLRTOT,2)+'</b></td>':'')+'<td title="'+h(x.DESCRLOCAL||"")+'">'+h(x.CODLOCAL||"")+(x.DESCRLOCAL?" \u00b7 "+h(x.DESCRLOCAL):"")+'</td></tr>';}).join("")+
   '</tbody><tfoot><tr><td colspan="'+($$()?7:6)+'" style="text-align:right;color:var(--mu)">'+it.length+' itens'+($$()?' \u00b7 total</td><td class="n"><b>'+fR(tot)+'</b></td>':'</td>')+'<td></td></tr></tfoot></table></div>':'<div class="hint">Ordem de Produ\u00e7\u00e3o sem itens cadastrados.</div>';
 }).catch(function(e){$("dItens").innerHTML='<div class="hint" style="color:#ef4444">Erro ao carregar itens: '+h(e.message)+'</div>';});
}
/* ---------- fluxo da OP ---------- */
var STN={L:"Liberada",A:"Em atendimento",P:"Pendente"};
var TOPDEMO={NUORC:[9901,"OR\u00c7AMENTO MONTAGEM"],NUSOL:[9902,"SOLICITA\u00c7\u00c3O MATERIAL"],NUNFMP:[9903,"RECLASSIFICA\u00c7\u00c3O MP"],NUNFPA:[9904,"RECLASSIFICA\u00c7\u00c3O PA"]};
function dDiff(a,b){var x=pD(a),y=pD(b);if(!x||!y)return null;return Math.round((y-x)/864e5);}
function fDurC(n){n=Math.abs(n||0);if(n<1)return "hoje";if(n<=45)return n+" d";if(n<365){var m=Math.round(n/30);return m+(m===1?" m\u00eas":" meses");}var a=Math.round(n/365);return a+(a===1?" ano":" anos");}
function fDur(n){if(n==null)return "";if(n<=0)return "mesmo dia";return n===1?"1 dia":n+" dias";}
function nota(v){if(v==null||v==="")return null;return S.notas[String(parseInt(v,10))]||null;}
function fluxoSteps(r){
 if(r._local){var u=updOf("op:"+r.OP),ex=u.filter(function(x){return x.sit!=="pronto";}).slice(-1)[0],pr=u.filter(function(x){return x.sit==="pronto";})[0];
  var s2=[{k:"OP",t:"Ordem registrada",v:r.OP,dt:r.DATA,u:r.NOMEUSU,ok:true},{k:"EXEC",t:"Em execu\u00e7\u00e3o",v:ex?1:null,dt:ex?iso(new Date(ex.t)):null},{k:"FIM",t:"Pronto para entrega",v:pr?1:null,dt:pr?iso(new Date(pr.t)):null}];
  var pv=null;s2.forEach(function(x){x.ok=x.ok||!!x.v;if(x.ok&&x.dt){x.dur=pv?dDiff(pv,x.dt):null;pv=x.dt;}});s2.last=pv;s2.wait=pv?dDiff(pv,iso(today0())):null;return s2;}
 var st=[
  {k:"OP",t:'Ordem de Produ\u00e7\u00e3o criada',v:r.OP,dt:r.DHINC?String(r.DHINC).slice(0,10):r.DATA,u:r.NOMEUSU,ok:true},
  {k:"NUORC",t:"Or\u00e7amento",v:r.NUORC,nota:1},
  {k:"NUSOL",t:"Solicita\u00e7\u00e3o de material",v:r.NUSOL,nota:1},
  {k:"NUNFMP",t:'Nota fiscal de baixa da mat\u00e9ria-prima',v:r.NUNFMP,nota:1},
  {k:"NUNFPA",t:'Nota fiscal de entrada do produto acabado',v:r.NUNFPA,nota:1},
  {k:"NUOS",t:"Ordem de servi\u00e7o",v:r.NUOS,osx:1}
 ];
 var prev=null,today=iso(today0());
 st.forEach(function(x){
  x.ok=x.ok||(x.v!=null&&x.v!==""&&String(x.v)!=="0");
  if(x.nota&&x.ok){x.n=nota(x.v);if(x.n&&x.n.DTNEG)x.dt=x.n.DTNEG;}
  if(x.osx){x.o=osOf(x.v);if(S.osOk)x.ok=!!x.o;if(x.o&&x.o.DTABER)x.dt=x.o.DTABER;}
  if(x.ok&&x.dt){x.dur=prev?dDiff(prev,x.dt):null;prev=x.dt;}
 });
 st.last=prev; st.wait=prev?dDiff(prev,today):null;
 return st;
}
function waitCls(n){return n==null?"":(n>=C.critDays?"c":(n>=C.warnDays?"w":""));}
function fluxoHTML(r,s,sts,cur){
 var st=fluxoSteps(r),prox=st.filter(function(x){return !x.ok;})[0],feitos=st.filter(function(x){return x.ok;}).length,pct=Math.round(feitos*100/st.length);
 var docFim=!!(st[4]&&st[4].ok),warn="",fin=isFinal(r);
 if(docFim&&!fin)warn='<div class="fx-w">'+ic("alert")+'<span>A Nota fiscal de reclassifica\u00e7\u00e3o do produto acabado j\u00e1 existe, mas o status continua <b>'+h(s.label)+'</b>. Verifique se a Ordem de Produ\u00e7\u00e3o j\u00e1 foi conclu\u00edda e o status n\u00e3o foi atualizado.</span></div>';
 else if(!fin&&prox&&st.wait!=null&&st.wait>=C.critDays)warn='<div class="fx-w">'+ic("alert")+'<span>Parada h\u00e1 <b>'+st.wait+' dias</b> aguardando <b>'+h(prox.t)+'</b> (limite cr\u00edtico: '+C.critDays+' d).</span></div>';
 var total=dDiff(st[0].dt,fin?st.last:iso(today0()));
 var resumo='<div class="fx-r"><div><div class="l">Etapa atual</div><div class="v"><span class="st" style="--sc:'+s.color+'">'+h(s.label)+'</span></div></div>'+
  '<div><div class="l">'+(fin?"Tempo total":"Tempo total at\u00e9 agora")+'</div><div class="v">'+fDur(total)+'</div></div>'+
  '<div><div class="l">Prazo estimado</div><div class="v">'+prazoHTML(r)+'</div></div>'+
  '<div><div class="l">Pr\u00f3ximo passo</div><div class="v">'+(fin?"\u2014 finalizada":(prox?h(prox.t.split(" (")[0])+(st.wait!=null?' <span class="age '+waitCls(st.wait)+'" style="margin:0">h\u00e1 '+fDurC(st.wait)+'</span>':''):(cur>=0&&cur<sts.length-1?"Avan\u00e7ar para "+h(C.statuses[sts[cur+1]].label):'Concluir Ordem de Produ\u00e7\u00e3o')))+'</div></div>'+
  '<div style="min-width:140px"><div class="l">Documentos gerados</div><div class="v">'+feitos+'/'+st.length+'</div><div class="pb"><i style="width:'+pct+'%"></i></div></div></div>';
 /* linha do tempo proporcional */
 var segs=[];st.forEach(function(x){if(x.ok&&x.dur!=null)segs.push({t:x.t.split(" (")[0],d:Math.max(x.dur,0.4),r:x.dur,c:"done"});});
 if(!fin&&prox&&st.wait!=null)segs.push({t:"Aguardando "+prox.t.split(" (")[0],d:Math.max(st.wait,0.4),r:st.wait,c:"wait "+waitCls(st.wait)});
 var sum=segs.reduce(function(a,x){return a+x.d;},0)||1;
 var gantt=segs.length?'<div class="l2">Tempo por processo</div><div class="gt">'+segs.map(function(x){return '<div class="gt-s '+x.c+'" style="flex:'+x.d+'" title="'+h(x.t)+': '+fDur(x.r)+'"><b>'+fDur(x.r)+'</b><span>'+h(x.t)+'</span></div>';}).join("")+'</div>':'';
 var lst='<div class="fx">'+st.map(function(x,i){
  var det;
  if(x.ok){
   if(x.k==="OP")det=fD(x.dt)+(r.DHINC?" "+h(String(r.DHINC).slice(11)):"")+(x.u?" \u00b7 "+h(x.u):"");
   else if(x.nota){var n=x.n;det='N\u00famero \u00fanico '+h(x.v)+(n?(n.NUMNOTA&&String(n.NUMNOTA)!=="0"?" \u00b7 NF "+h(n.NUMNOTA):"")+" \u00b7 TOP "+h(n.CODTIPOPER)+(n.DESCROPER?" "+h(n.DESCROPER):"")+" \u00b7 "+fD(n.DTNEG)+' <span class="sn sn-'+h(n.STATUSNOTA)+'">'+h(STN[n.STATUSNOTA]||n.STATUSNOTA||"")+'</span>':(S.notasOk?' <span style="color:var(--mu)">(n\u00e3o localizado na TGFCAB)</span>':""));}
   else if(x.osx&&x.o){var o=x.o;det="N\u00ba "+h(x.v)+' \u00b7 <span class="sn '+(osFechada(o)?"sn-L":"sn-A")+'">'+h(osLabel(o)||"-")+'</span>'+(o.DTABER?" \u00b7 aberta "+fD(o.DTABER):"")+(o.DTPREV&&!osFechada(o)?" \u00b7 previs\u00e3o "+fD(o.DTPREV):"")+(o.DTFECH?" \u00b7 fechada "+fD(o.DTFECH)+" ("+fDur(dDiff(o.DTABER,o.DTFECH))+")":"")+(o.RESPNOME||o.RESP?" \u00b7 "+h(o.RESPNOME||o.RESP):"");}
   else det="N\u00ba "+h(x.v)+' <span style="color:var(--mu)">(mapeie a tabela de Ordem de Servi\u00e7o em Fonte de dados para ver situa\u00e7\u00e3o e datas)</span>';
  }else det=(x===prox&&!fin&&st.wait!=null)?'aguardando h\u00e1 <b class="age '+waitCls(st.wait)+'" style="margin:0">'+fDurC(st.wait)+'</b>':"n\u00e3o gerado";
  var dur=x.ok&&x.dur!=null?'<span class="fx-du" title="Tempo desde o passo anterior">+'+fDur(x.dur)+'</span>':'';
  return '<div class="fx-i'+(x.ok?" ok":(x===prox?" nx":""))+'"><span class="fx-n">'+(x.ok?"\u2713":(i+1))+'</span><div class="fx-b"><div class="fx-t">'+h(x.t)+(x===prox&&!fin?' <em>pr\u00f3ximo</em>':'')+dur+'</div><div class="fx-d">'+det+'</div></div></div>';}).join("")+'</div>';
 return '<div class="sec">Fluxo da Ordem de Produ\u00e7\u00e3o</div>'+resumo+warn+gantt+
  (cur>=0?'<div class="l2">Etapas de produ\u00e7\u00e3o</div><div class="tl" style="--sc:'+s.color+'">'+sts.map(function(k,i){return '<div class="'+(i<=cur?"ok":"")+'">'+h(C.statuses[k].label)+'</div>';}).join("")+'</div>':"")+
  '<div class="l2">Documentos vinculados</div>'+lst+
  '<div class="hint" style="margin-top:4px">Tempos calculados pela data de inclus\u00e3o da Ordem de Produ\u00e7\u00e3o, pela data de negocia\u00e7\u00e3o (DTNEG) de cada nota e pela data de abertura da Ordem de Servi\u00e7o.</div>';
}
/* Hip\u00f3tese: Nr. Or\u00e7amento / Solic. Material / NF Reclas. s\u00e3o NUNOTA da TGFCAB. Carga em lote, blocos de 900. */
function loadNotasBatch(rows){
 if(S.demo)return Promise.resolve();
 var set={};rows.forEach(function(r){["NUORC","NUSOL","NUNFMP","NUNFPA"].forEach(function(k){var n=parseInt(r[k],10);if(!isNaN(n)&&n>0&&!S.notas[n])set[n]=1;});});
 var all=Object.keys(set);if(!all.length){S.notasOk=true;return Promise.resolve();}
 var chunks=[];for(var i=0;i<all.length;i+=900)chunks.push(all.slice(i,i+900));
 return chunks.reduce(function(p,c){return p.then(function(){
  return q("SELECT CAB.NUNOTA, CAB.NUMNOTA, CAB.CODTIPOPER, TOP.DESCROPER, TO_CHAR(CAB.DTNEG,'YYYY-MM-DD') DTNEG, CAB.STATUSNOTA FROM TGFCAB CAB, TGFTOP TOP WHERE TOP.CODTIPOPER(+) = CAB.CODTIPOPER AND TOP.DHALTER(+) = CAB.DHTIPOPER AND CAB.NUNOTA IN ("+c.join(",")+")")
   .then(function(rs){rs.map(up).forEach(function(x){S.notas[String(x.NUNOTA)]=x;});});});},Promise.resolve())
  .then(function(){S.notasOk=true;}).catch(function(e){console.warn("TGFCAB",e);});
}
function loadNotas(r){
 var miss=fluxoSteps(r).filter(function(x){return x.nota&&x.ok&&!x.n;});
 if(!miss.length||S.demo)return;
 loadNotasBatch([r]).then(function(){if($("dr").classList.contains("on"))openOP(r.OP);});
}
/* prazo: campo mapeado; sen\u00e3o estimado = \u00faltima data do fluxo + tempo m\u00e9dio hist\u00f3rico dos processos que faltam */
function addD(s,n){var d=pD(s);if(!d)return null;d.setDate(d.getDate()+Math.round(n));return iso(d);}
function prazoOP(r){
 var st=fluxoSteps(r),fin=isFinal(r),hoje=iso(today0()),out={};
 if(fin){out.fim=true;out.cancel=sitOP(r)==="info";out.dt=st.last||r.DATA;return out;}
 if(r.PRAZO){out.dt=r.PRAZO;out.src="campo";}
 else{
  var tm=S.tm||[],keys=["NUORC","NUSOL","NUNFMP","NUNFPA"],base=st.last||r.DATA,soma=0,ok=true;
  var feitos={};st.forEach(function(x){if(x.ok)feitos[x.k]=1;});
  keys.forEach(function(k,i){if(!feitos[k]){var m=tm[i];if(m&&m.v!=null)soma+=m.v;else ok=false;}});
  if(ok&&tm.length){out.dt=addD(base,soma);out.src="estimado pelo hist\u00f3rico";if(out.dt<hoje&&soma>0&&!st.wait){}}
  else{out.dt=addD(r.DATA,C.prazoPadrao);out.src="prazo padr\u00e3o ("+C.prazoPadrao+" d)";}
 }
 out.rest=dDiff(hoje,out.dt);
 out.cls=out.rest<0?"c":(out.rest<=3?"w":"");
 out.txt=out.rest<0?"vencido "+fDurC(-out.rest):(out.rest===0?"vence hoje":"faltam "+fDurC(out.rest));
 return out;
}
function prazoHTML(r,full){var p=prazoOP(r);
 if(p.fim)return p.cancel?'<span class="pz">Cancelada</span>':'<span class="pz ok">Conclu\u00edda '+fD(p.dt).slice(0,5)+'</span>';
 return '<span class="pz '+p.cls+'" title="Prazo '+h(p.src)+': '+fD(p.dt)+'">'+fD(p.dt).slice(0,5)+' <i class="pzb">'+p.txt+'</i>'+(full?' <small>('+h(p.src)+')</small>':'')+'</span>';}
/* ---------- ordens de servi\u00e7o ---------- */
function osOk(){return !!(ident(C.map.os.table)&&M("os","numos"));}
function osOf(v){if(v==null||v==="")return null;return S.os[String(parseInt(v,10))]||null;}
function osLabel(o){if(!o)return "";var s=o.SIT==null?"":String(o.SIT);return S.osSit[s]||s;}
function osFechada(o){return !!(o&&(o.DTFECH||/fech|conclu|encerr|finaliz/.test(norm(osLabel(o)))));}
function loadOSBatch(rows){
 if(S.demo||!osOk())return Promise.resolve();
 var T=ident(C.map.os.table),F=M("os","numos"),set={};
 rows.forEach(function(r){var n=parseInt(r.NUOS,10);if(!isNaN(n)&&n>0&&!S.os[n])set[n]=1;});
 var all=Object.keys(set),chunks=[];for(var i=0;i<all.length;i+=900)chunks.push(all.slice(i,i+900));
 function c(k,a,dt){var f=M("os",k);return f?(dt?"TO_CHAR(O."+f+",'YYYY-MM-DD') "+a:"O."+f+" "+a):"NULL "+a;}
 var sel=["O."+F+" NUMOS",c("sit","SIT"),c("dtaber","DTABER",1),c("dtprev","DTPREV",1),c("dtfech","DTFECH",1),M("os","resp")?"SUBSTR(TO_CHAR(O."+M("os","resp")+"),1,60) RESP, (SELECT MAX(U3.NOMEUSU) FROM TSIUSU U3 WHERE TO_CHAR(U3.CODUSU) = TO_CHAR(O."+M("os","resp")+")) RESPNOME":"NULL RESP, NULL RESPNOME"].join(", ");
 var p=Promise.resolve();
 if(M("os","sit"))p=q("SELECT O.VALOR, O.OPCAO FROM TDDOPC O, TDDCAM C WHERE O.NUCAMPO = C.NUCAMPO AND C.NOMETAB = "+sqlStr(T)+" AND C.NOMECAMPO = "+sqlStr(M("os","sit"))).then(function(rs){rs.map(up).forEach(function(x){S.osSit[String(x.VALOR)]=x.OPCAO;});}).catch(function(){});
 return chunks.reduce(function(pp,ch){return pp.then(function(){return q("SELECT "+sel+" FROM "+T+" O WHERE O."+F+" IN ("+ch.join(",")+")").then(function(rs){rs.map(up).forEach(function(x){S.os[String(x.NUMOS)]=x;});});});},p)
  .then(function(){S.osOk=true;}).catch(function(e){console.warn("OS",e);});
}
/* tempo m\u00e9dio entre processos (painel) */
function tempoMedio(rows){
 var pares=[["OP","NUORC",'Ordem de Produ\u00e7\u00e3o \u2192 Or\u00e7amento'],["NUORC","NUSOL","Or\u00e7amento \u2192 Solicita\u00e7\u00e3o"],["NUSOL","NUNFMP",'Solicita\u00e7\u00e3o \u2192 Nota de mat\u00e9ria-prima'],["NUNFMP","NUNFPA",'Nota de mat\u00e9ria-prima \u2192 Nota de produto acabado']],acc={};
 rows.forEach(function(r){var st=fluxoSteps(r),by={};st.forEach(function(x){if(x.ok&&x.dt)by[x.k]=x.dt;});
  pares.forEach(function(p){if(by[p[0]]&&by[p[1]]){var d=dDiff(by[p[0]],by[p[1]]);if(d!=null&&d>=0){acc[p[2]]=acc[p[2]]||{s:0,n:0};acc[p[2]].s+=d;acc[p[2]].n++;}}});});
 return pares.map(function(p){var a=acc[p[2]];return {t:p[2],v:a?a.s/a.n:null,n:a?a.n:0};});
}
function closeDr(){$("dr").classList.remove("on");$("cfgP").classList.remove("on");$("ov").classList.remove("on");}

/* ---------- personaliza\u00e7\u00e3o ---------- */
var TABS=[["aparencia","Apar\u00eancia"],["status","Etapas"],["cartoes","Cart\u00f5es & KPIs"],["grade","Grade"],["alertas","Alertas & TV"],["pecas","Cat\u00e1logo de pe\u00e7as"],["situacoes","Situa\u00e7\u00f5es"],["equipe","Equipe",1],["integ","Integra\u00e7\u00f5es",1],["dados","Fonte de dados",1],["backup","Backup"]];
function openCfg(tab){if(tab)S.cfgTab=tab;$("ov").classList.add("on");$("cfgP").classList.add("on");renderCfg();}
function row(l,inner){return '<div class="row"><label>'+l+'</label>'+inner+'</div>';}
function seg(id,opts,val){return '<div class="seg" data-seg="'+id+'">'+opts.map(function(o){return '<button data-val="'+o[0]+'" class="'+(String(val)===String(o[0])?"on":"")+'">'+o[1]+'</button>';}).join("")+'</div>';}
function chk(path,lbl,val){return '<label class="tg"><input type="checkbox" data-chk="'+path+'"'+(val?" checked":"")+'> '+lbl+'</label>';}
function renderCfg(){
 var p=$("cfgP"),t=S.cfgTab,b="";if(!ehAdmin()&&(t==="equipe"||t==="integ"||t==="dados")){t=S.cfgTab="aparencia";}
 if(t==="aparencia"){
  b=row("T\u00edtulo",'<input type="text" data-in="title" value="'+h(C.title)+'">')+row("Subt\u00edtulo",'<input type="text" data-in="subtitle" value="'+h(C.subtitle)+'">')+
   row("Logo",'<input type="file" accept="image/*" id="cLogo" style="flex:1">'+(C.logo?'<button class="ib" id="cLogoX">Remover</button>':""))+
   row("Tema",seg("theme",[["dark","Escuro"],["light","Claro"],["auto","Autom\u00e1tico"]],C.theme))+
   row("Cor de destaque",'<div class="sw">'+["#F57F26","#DD0021","#E6B800","#2f80ed","#16a34a","#7c3aed","#0891b2","#0f172a"].map(function(c){return '<button data-acc="'+c+'" class="'+(C.accent===c?"on":"")+'" style="background:'+c+'"></button>';}).join("")+'<input type="color" data-in="accent" value="'+h(C.accent)+'" style="width:34px;height:28px;border:0;background:none"></div>')+
   row("Densidade",seg("dens",[["normal","Confort\u00e1vel"],["compact","Compacta"]],C.dens))+
   row("Tamanho da fonte",'<input type="range" min="0.85" max="1.4" step="0.05" data-in="fs" value="'+C.fs+'" style="flex:1"><span>'+Math.round(C.fs*100)+'%</span>')+
   row("Kanban",'<div class="row" style="margin:0">'+chk("fit","Ajustar todas as etapas \u00e0 tela (sem rolagem lateral)",C.fit)+'</div>')+
   row("Largura das colunas",'<input type="range" min="220" max="420" step="10" data-in="colW" value="'+C.colW+'" style="flex:1"><span>'+C.colW+'px</span>')+
   row("Tela inicial",seg("inicio",[["colab","Colaboradores"],["gestor","Vis\u00e3o gestor"]],C.inicio))+
   row("Voltar \u00e0 tela inicial",'<select data-in="kioskSec">'+[[0,"Nunca"],[60,"ap\u00f3s 1 min parado"],[90,"ap\u00f3s 1min30 parado"],[180,"ap\u00f3s 3 min parado"]].map(function(o){return '<option value="'+o[0]+'"'+(C.kioskSec==o[0]?" selected":"")+'>'+o[1]+'</option>';}).join("")+'</select>')+
   row("Perfil",seg("perfil",[["gestor","Gestor (com custos)"],["operador","Colaborador (sem valores)"]],C.perfil))+
   row("Vis\u00e3o inicial",seg("view",[["andamento","Andamento"],["calendario","Calend\u00e1rio"],["kanban","Kanban"],["painel","Vis\u00e3o geral"],["grade","Grade"]],C.view));
 }else if(t==="status"){
  b='<div class="hint">Arraste para reordenar as etapas da linha. Defina r\u00f3tulo, cor, se aparece no Kanban/Painel e se \u00e9 etapa <b>final</b> (n\u00e3o gera alerta de atraso).</div><div class="sl" id="stL">'+
   stList().map(function(k){var s=C.statuses[k];return '<div class="si" draggable="true" data-sk="'+h(k)+'"><span class="hd">'+ic("drag")+'</span><code title="Valor gravado no banco">'+h(k)+'</code><input type="color" data-sc="'+h(k)+'" value="'+h(s.color)+'"><input type="text" data-sl="'+h(k)+'" value="'+h(s.label)+'">'+
    '<label class="tg"><input type="checkbox" data-sv="'+h(k)+'"'+(s.hidden?"":" checked")+'>vis\u00edvel</label><label class="tg"><input type="checkbox" data-sf="'+h(k)+'"'+(s.final?" checked":"")+'>final</label></div>';}).join("")+'</div>'+
   row("Finais no Kanban",'<select data-in="hideFinalDays"><option value="0"'+(C.hideFinalDays==0?" selected":"")+'>Mostrar todas</option>'+[7,15,30,60,90].map(function(d){return '<option value="'+d+'"'+(C.hideFinalDays==d?" selected":"")+'>S\u00f3 \u00faltimos '+d+' dias</option>';}).join("")+'</select>')+
   row("Cart\u00f5es por coluna",'<input type="number" min="10" max="500" data-in="kanbanLimit" value="'+C.kanbanLimit+'">');
 }else if(t==="cartoes"){
  var cf=[["prazo","Prazo estimado"],["resp","Respons\u00e1vel atual"],["obra","Obra"],["fluxo","Processo/documentos (mini fluxo)"],["pa",'Produto (produto acabado)'],["parc","Parceiro"],["data","Data"],["qtd","Quantidade"],["custo","Custo total"],["obs","Observa\u00e7\u00e3o"],["emp","Empresa"],["usu","Usu\u00e1rio inclus\u00e3o"],["orc",'N\u00famero do Or\u00e7amento']];
  var kp=[["hoje","Para hoje"],["semresp","Sem respons\u00e1vel"],["os",'Ordens de Servi\u00e7o em aberto'],["total",'Ordens de Produ\u00e7\u00e3o no filtro'],["abertas","Em aberto"],["atras","Atrasadas"],["crit","Cr\u00edticas"],["custo","Custo total"],["concl","Conclu\u00eddas"],["ticket",'Custo m\u00e9dio/Ordem de Produ\u00e7\u00e3o'],["idade","Idade m\u00e9dia aberta"]];
  b='<div class="sec">Campos do cart\u00e3o (Kanban)</div><div style="display:grid;grid-template-columns:1fr 1fr;gap:8px">'+cf.map(function(c){return chk("cardFields."+c[0],c[1],C.cardFields[c[0]]);}).join("")+'</div>'+
   '<div class="sec">Indicadores (KPIs)</div><div style="display:grid;grid-template-columns:1fr 1fr;gap:8px">'+kp.map(function(c){return chk("kpis."+c[0],c[1],C.kpis[c[0]]);}).join("")+'</div>';
 }else if(t==="grade"){
  b='<div class="hint">Arraste para ordenar as colunas da Grade; marque as vis\u00edveis.</div><div class="sl" id="colL">'+C.cols.map(function(c,i){return '<div class="si" draggable="true" data-ci="'+i+'"><span class="hd">'+ic("drag")+'</span><label class="tg" style="flex:1;color:var(--tx)"><input type="checkbox" data-cv="'+i+'"'+(c[1]?" checked":"")+'> '+COLDEF[c[0]][0]+'</label></div>';}).join("")+'</div>';
 }else if(t==="alertas"){
  b='<div class="hint">Idade = dias desde a <b>Data</b> da Ordem de Produ\u00e7\u00e3o (a tela n\u00e3o guarda a data de cada mudan\u00e7a de status). Etapas finais n\u00e3o entram em alerta.</div>'+
   row("Prazo padr\u00e3o (dias)",'<input type="number" min="1" data-in="prazoPadrao" value="'+C.prazoPadrao+'">')+
   '<div class="hint">Prazo da Ordem de Produ\u00e7\u00e3o: usa o campo de prazo/data prevista se estiver mapeado em Fonte de dados. Sem campo, estima pela \u00faltima data do fluxo + tempo m\u00e9dio hist\u00f3rico dos processos que faltam. Sem hist\u00f3rico, usa Data da Ordem de Produ\u00e7\u00e3o + prazo padr\u00e3o.</div>'+
   row("Atrasada a partir de (dias)",'<input type="number" min="1" data-in="warnDays" value="'+C.warnDays+'">')+row("Cr\u00edtica a partir de (dias)",'<input type="number" min="1" data-in="critDays" value="'+C.critDays+'">')+
   row("Atualiza\u00e7\u00e3o autom\u00e1tica",'<select data-in="refreshSec">'+[[0,"Desligada"],[30,"30 s"],[60,"1 min"],[120,"2 min"],[300,"5 min"],[600,"10 min"]].map(function(o){return '<option value="'+o[0]+'"'+(C.refreshSec==o[0]?" selected":"")+'>'+o[1]+'</option>';}).join("")+'</select>')+
   row("Alternar etapas a cada",'<select data-in="cycleSec">'+[[8,"8 s"],[10,"10 s"],[15,"15 s"],[20,"20 s"],[30,"30 s"],[60,"1 min"]].map(function(o){return '<option value="'+o[0]+'"'+(C.cycleSec==o[0]?" selected":"")+'>'+o[1]+'</option>';}).join("")+'</select>')+
   '<div class="row"><label></label>'+chk("cycleFinals","Incluir etapas finais (Conclu\u00edda/Cancelada) na altern\u00e2ncia",C.cycleFinals)+'</div>'+
   '<div class="row"><label></label>'+chk("tvColab","No modo TV, usar a vis\u00e3o Colaborador (sem valores)",C.tvColab)+'</div>'+
   '<div class="row"><label></label>'+chk("tvCycle","Ao entrar no modo TV, come\u00e7ar alternando etapas",C.tvCycle)+'</div>'+
   row("Modo TV: alternar vis\u00f5es",'<select data-in="tvRotate">'+[[0,"N\u00e3o alternar"],[20,"a cada 20 s"],[30,"a cada 30 s"],[60,"a cada 1 min"]].map(function(o){return '<option value="'+o[0]+'"'+(C.tvRotate==o[0]?" selected":"")+'>'+o[1]+'</option>';}).join("")+'</select>')+
   '<div class="hint">Atalhos: <b>1/2/3</b> trocam a vis\u00e3o \u00b7 <b>/</b> busca \u00b7 <b>R</b> atualiza \u00b7 <b>F</b> modo TV \u00b7 <b>Esc</b> fecha pain\u00e9is.</div>';
 }else if(t==="dados"){
  b=mapHTML();
 }else if(t==="equipe"){
  var eq=C.equipe||[];
  b='<div class="hint">Cadastre quem recebe Ordens de Produ\u00e7\u00e3o e Ordem de Servi\u00e7o. Eles aparecem na tela inicial (mesmo sem tarefas) e na lista de atribui\u00e7\u00e3o do gestor. O c\u00f3digo de usu\u00e1rio do Sankhya \u00e9 usado quando o campo respons\u00e1vel guarda c\u00f3digo.</div>'+
   '<div class="sl" id="eqL">'+eq.map(function(p,i){return '<div class="si"><input type="text" data-eqn="'+i+'" value="'+h(p.nome)+'" placeholder="Nome"><input type="text" data-eqc="'+i+'" value="'+h(p.cod||"")+'" placeholder="C\u00f3digo usu\u00e1rio" style="flex:0 0 110px"><input type="text" data-equ="'+i+'" value="'+h(p.usuario||userOf(p.nome||""))+'" placeholder="usu\u00e1rio" style="flex:0 0 120px"><button class="ib" data-eqs="'+i+'" title="Definir senha">'+(p.senha?"Trocar senha":"Definir senha")+'</button><select data-eqp="'+i+'" style="height:28px;border-radius:6px;border:1px solid var(--ln);background:var(--pn)"><option value="colab"'+(p.papel!=="gestor"?" selected":"")+'>Colaborador</option><option value="gestor"'+(p.papel==="gestor"?" selected":"")+'>Gestor</option><option value="admin"'+(p.papel==="admin"?" selected":"")+'>Administrador</option></select><button class="ib" data-eqx="'+i+'" title="Remover">'+ic("x")+'</button></div>';}).join("")+'</div>'+
   '<div style="display:flex;gap:8px;margin-top:8px;flex-wrap:wrap"><button class="ib" id="eqAdd">+ Adicionar pessoa</button><button class="ib" id="eqImp">Importar nomes dos dados</button></div>'+
   '<div class="sec">Gravar atribui\u00e7\u00e3o no Sankhya</div>'+
   '<div class="hint">Desligado: o gestor s\u00f3 visualiza. Ligado: o bot\u00e3o Atribuir grava o campo <b>Respons\u00e1vel atual</b> da Ordem de Produ\u00e7\u00e3o pelo servi\u00e7o DatasetSP.save do Sankhya, com a sess\u00e3o de quem est\u00e1 logado (respeita as permiss\u00f5es dele). <b>Valide antes em poucas Ordens de Produ\u00e7\u00e3o</b>: altera dados reais.</div>'+
   '<div class="row"><label></label>'+chk("wr.on","Permitir gravar respons\u00e1vel no Sankhya",C.wr.on)+'</div>'+
   row("Entidade (inst\u00e2ncia)",'<input type="text" data-wr="entity" value="'+h(C.wr.entity)+'" placeholder="nome da inst\u00e2ncia da tela"><button class="ib" id="wrFind">Detectar</button>')+
   row("O campo guarda",seg("wrtipo",[["cod","C\u00f3digo do usu\u00e1rio"],["nome","Nome (texto)"]],C.wr.tipo));
 }else if(t==="pecas"){
  b='<div class="hint">C\u00f3digos das pe\u00e7as usados na compra e no reparo. Cole uma pe\u00e7a por linha no formato <b>c\u00f3digo;descri\u00e7\u00e3o</b> (d\u00e1 para copiar de uma planilha). Eles aparecem ao registrar uma ordem.</div><textarea id="pcTx" rows="16" style="width:100%;font-family:Consolas,monospace;font-size:.9em;border:1px solid var(--ln);border-radius:8px;padding:10px;background:var(--pn2);color:var(--tx)">'+h(REG.pecas.map(function(p){return p.cod+";"+p.desc;}).join("\n"))+'</textarea><div style="display:flex;gap:8px;margin-top:8px"><button class="ib pri" id="pcSave">Salvar cat\u00e1logo</button><span style="color:var(--mu);align-self:center">'+REG.pecas.length+' pe\u00e7as</span></div>';
 }else if(t==="situacoes"){
  var SC=sitCat();
  b='<div class="hint">Lista de situa\u00e7\u00f5es que colaboradores e gestores escolhem em cada Ordem de Produ\u00e7\u00e3o e Ordem de Servi\u00e7o, como na aba <b>Situa\u00e7\u00e3o do Servi\u00e7o</b> do Sankhya. Informe o <b>c\u00f3digo do Sankhya</b> para manter a mesma numera\u00e7\u00e3o.</div>'+
   '<div class="sc-l"><div class="sc-h"><span>Cor</span><span>Descri\u00e7\u00e3o</span><span>C\u00f3d. Sankhya</span><span>Vale para</span><span title="Exige observa\u00e7\u00e3o">Obs.</span><span title="Encerra a ordem">Encerra</span><span></span></div>'+
   SC.map(function(s,i){return '<div class="sc-r"><input type="color" data-sc="'+i+'.c" value="'+h(s.c)+'"><input type="text" data-sc="'+i+'.d" value="'+h(s.d)+'" maxlength="60"><input type="text" data-sc="'+i+'.snk" value="'+h(s.snk||"")+'" maxlength="10" placeholder="-"><select data-sc="'+i+'.t">'+[["ambos","Ambas"],["op","Produ\u00e7\u00e3o"],["os","Servi\u00e7o"]].map(function(o){return '<option value="'+o[0]+'"'+((s.t||"ambos")===o[0]?" selected":"")+'>'+o[1]+'</option>';}).join("")+'</select><input type="checkbox" data-sc="'+i+'.obs"'+(s.obs?" checked":"")+'><input type="checkbox" data-sc="'+i+'.fim"'+(s.fim?" checked":"")+'><button class="ib" data-scdel="'+i+'" title="Remover">'+ic("x")+'</button></div>';}).join("")+'</div>'+
   '<div class="row" style="gap:8px"><button class="ib pri" id="scAdd">+ Nova situa\u00e7\u00e3o</button><button class="ib" id="scReset">Restaurar padr\u00e3o</button></div>'+
   '<div class="hint">Situa\u00e7\u00f5es removidas continuam aparecendo no hist\u00f3rico j\u00e1 registrado.</div>';
 }else if(t==="integ"){
  b=integHTML();
 }else if(t==="backup"){
  b='<div class="hint">A personaliza\u00e7\u00e3o fica salva neste navegador. Exporte para levar a outro computador/usu\u00e1rio ou para a TV da linha.</div>'+
   '<div style="display:flex;gap:8px;flex-wrap:wrap"><button class="ib" id="cExp">'+ic("dl")+'Exportar configura\u00e7\u00e3o</button><label class="ib">Importar<input type="file" id="cImp" accept=".json" style="display:none"></label><button class="ib" id="cRst" style="color:#ef4444">Restaurar padr\u00e3o</button></div>'+
   '<div class="hint" style="margin-top:16px">Syntech v'+VERSION+' \u00b7 '+(C.wr.on?"grava\u00e7\u00e3o de respons\u00e1vel ligada":"somente leitura (n\u00e3o grava no banco)")+' \u00b7 '+(HAS_SNK?"conectado ao Sankhya":"modo demonstra\u00e7\u00e3o")+'</div>';
 }
 p.innerHTML='<div class="dh"><h2>'+ic("cfg")+' Personalizar</h2><div class="sp"></div><button class="ib" id="cClose">'+ic("x")+'</button></div><div class="tabs">'+TABS.filter(function(x){return !x[2]||ehAdmin();}).map(function(x){return '<button data-tab="'+x[0]+'" class="'+(t===x[0]?"on":"")+'">'+x[1]+'</button>';}).join("")+'</div><div class="db">'+b+'</div>'+
  '<div class="df">'+(t==="dados"?'<button class="ib pri" id="mSave">Salvar mapeamento e carregar</button>':'<button class="ib pri" id="cOk">Concluir</button>')+'</div>';
 bindCfg();
}
/* --- assistente de mapeamento (dicion\u00e1rio de dados TDDTAB/TDDCAM) --- */
var MP={cabFields:null,iteFields:null,res:null,which:"cab"};
function mapHTML(){
 if(!HAS_SNK)return '<div class="hint">Voc\u00ea est\u00e1 no <b>modo demonstra\u00e7\u00e3o</b> (arquivo aberto fora do Sankhya). Ao publicar o componente no Sankhya, este assistente localiza a tabela da tela Montagem de Quadros/Kits pelo dicion\u00e1rio de dados (TDDTAB/TDDCAM) e mapeia os campos automaticamente.</div>';
 function blk(w,keys,fields){
  var m=C.map[w],tb=m.table||"";
  var opts=function(cur){return '<option value="">\u2014 n\u00e3o usar \u2014</option>'+(fields||[]).map(function(f){return '<option value="'+h(f.NOMECAMPO)+'"'+(f.NOMECAMPO===cur?" selected":"")+'>'+h(f.NOMECAMPO+" \u00b7 "+(f.DESCRCAMPO||""))+'</option>';}).join("")+(cur&&!(fields||[]).some(function(f){return f.NOMECAMPO===cur;})?'<option value="'+h(cur)+'" selected>'+h(cur)+'</option>':"");};
  return '<div class="sec">'+(w==="cab"?'Cabe\u00e7alho (Ordem de Produ\u00e7\u00e3o)':(w==="ite"?"Itens (mat\u00e9ria-prima)":"Ordem de servi\u00e7o (opcional)"))+'</div>'+
   '<div class="row"><label>Tabela</label><input type="text" data-tb="'+w+'" value="'+h(tb)+'" placeholder="Ex.: AD_... (nome f\u00edsico)" style="text-transform:uppercase"><button class="ib" data-find="'+w+'">'+ic("srch")+'Procurar</button><button class="ib" data-lf="'+w+'">Ler campos</button></div>'+
   (MP.which===w&&MP.res?'<div class="res">'+(MP.res.length?MP.res.map(function(r){return '<div data-pick="'+h(r.NOMETAB)+'"><b>'+h(r.NOMETAB)+'</b> \u00b7 '+h(r.DESCRTAB||"")+'</div>';}).join(""):'<div>Nenhuma tabela encontrada.</div>')+'</div>':"")+
   '<div class="map">'+keys.map(function(k){return '<label class="'+(k[2]?"req":"")+'">'+k[1]+'</label><select data-mf="'+w+"."+k[0]+'">'+opts(m[k[0]]||"")+'</select>';}).join("")+'</div>';
 }
 return '<div class="hint">1) Procure a tabela (ex.: <b>MONTAGEM</b>, <b>QUADRO</b>, <b>KIT</b>) \u2192 2) clique nela \u2192 os campos s\u00e3o mapeados pela descri\u00e7\u00e3o do dicion\u00e1rio \u2192 3) confira e salve. Campos com * s\u00e3o obrigat\u00f3rios.</div>'+
  blk("cab",CAB_KEYS,MP.cabFields)+blk("ite",ITE_KEYS,MP.iteFields)+blk("os",OS_KEYS,MP.osFields)+
  '<div class="hint">Ordem de servi\u00e7o: informe a tabela onde ficam as Ordens de Servi\u00e7o (a mesma numera\u00e7\u00e3o do campo N\u00famero da Ordem de Servi\u00e7o da Ordem de Produ\u00e7\u00e3o). Com ela o Syntech mostra situa\u00e7\u00e3o, abertura, previs\u00e3o e fechamento de cada Ordem de Servi\u00e7o.</div>'+
  '<div class="sec">Abrir tela a partir do Syntech (opcional)</div>'+row("resourceID da tela",'<input type="text" data-in="resourceId" value="'+h(C.resourceId)+'" placeholder="ID do recurso da tela Montagem Quadros/Kits">')+
  '<div class="hint">O resourceID \u00e9 usado no bot\u00e3o "Abrir no Sankhya" (openApp) com a chave = campo N\u00famero Ordem de Produ\u00e7\u00e3o. Deixe vazio para ocultar o bot\u00e3o.</div>';
}
function findTables(w,txt){
 txt=String(txt||"").toUpperCase().replace(/[^A-Z0-9_ ]/g,"").trim();
 var terms=txt?[txt]:(w==="os"?["ORDEM DE SERV","OS"]:["MONTAGEM","QUADRO","KIT"]);
 var cond=terms.map(function(t){return "(UPPER(DESCRTAB) LIKE "+sqlStr("%"+t+"%")+" OR UPPER(NOMETAB) LIKE "+sqlStr("%"+t+"%")+")";}).join(" OR ");
 MP.which=w;
 q("SELECT NOMETAB, DESCRTAB FROM TDDTAB WHERE ("+cond+") AND ROWNUM <= 60").then(function(rs){MP.res=rs.map(up);renderCfg();}).catch(function(e){toast("Erro no dicion\u00e1rio: "+e.message);});
}
function readFields(w,auto){
 var T=ident(C.map[w].table);if(!T){toast("Informe o nome da tabela");return;}
 q("SELECT NOMECAMPO, DESCRCAMPO, TIPCAMPO FROM TDDCAM WHERE NOMETAB = "+sqlStr(T)+" ORDER BY NOMECAMPO").then(function(rs){
  rs=rs.map(up);if(!rs.length){toast("Tabela sem campos no dicion\u00e1rio: "+T);return;}
  if(w==="cab")MP.cabFields=rs;else if(w==="ite")MP.iteFields=rs;else MP.osFields=rs;
  if(auto)autoMap(w,rs);MP.res=null;renderCfg();toast(rs.length+" campos lidos de "+T);
 }).catch(function(e){toast("Erro: "+e.message);});
}
function autoMap(w,fields){
 var keys=w==="cab"?CAB_KEYS:(w==="ite"?ITE_KEYS:OS_KEYS),cand=[];
 keys.forEach(function(k){fields.forEach(function(f){var d=norm(f.DESCRCAMPO),n=norm(f.NOMECAMPO),best=0;
  k[3].forEach(function(a,ai){var sc=0;if(d===a)sc=100-ai;else if(d.indexOf(a)===0&&a.length>3)sc=60-ai;else if(a.length>4&&d.indexOf(a)>=0)sc=40-ai;if(n===a.replace(/ /g,""))sc=Math.max(sc,90);if(sc>best)best=sc;});
  if(best>0)cand.push([best,k[0],f.NOMECAMPO]);});});
 cand.sort(function(a,b){return b[0]-a[0];});
 var usedK={},usedF={},m={table:C.map[w].table};
 cand.forEach(function(c){if(!usedK[c[1]]&&!usedF[c[2]]){usedK[c[1]]=1;usedF[c[2]]=1;m[c[1]]=c[2];}});
 C.map[w]=m;
}
function dragList(id,attr,onDrop){
 var L=$(id);if(!L)return;var src=null;
 L.addEventListener("dragstart",function(e){src=e.target.closest(".si");if(src){src.classList.add("drag");try{e.dataTransfer.setData("text/plain","x");}catch(x){}}});
 L.addEventListener("dragend",function(){if(src)src.classList.remove("drag");src=null;});
 L.addEventListener("dragover",function(e){e.preventDefault();var t=e.target.closest(".si");if(!src||!t||t===src)return;var r=t.getBoundingClientRect();L.insertBefore(src,(e.clientY-r.top)>r.height/2?t.nextSibling:t);});
 L.addEventListener("drop",function(e){e.preventDefault();onDrop([].map.call(L.querySelectorAll(".si"),function(x){return x.getAttribute(attr);}));});
}
function setPath(path,v){var a=path.split("."),o=C;for(var i=0;i<a.length-1;i++)o=o[a[i]];o[a[a.length-1]]=v;}
function bindCfg(){
 var p=$("cfgP");
 $("cClose").onclick=closeDr;if($("cOk"))$("cOk").onclick=closeDr;
 [].forEach.call(p.querySelectorAll("[data-sc]"),function(el){el.onchange=function(){var k=el.getAttribute("data-sc").split("."),L=clone(sitCat()),s=L[+k[0]];if(!s)return;s[k[1]]=el.type==="checkbox"?(el.checked?1:0):el.value.trim();if(k[1]==="d"&&!s.d){renderCfg();return;}C.sitCat=L;saveCfg();render();};});
 [].forEach.call(p.querySelectorAll("[data-scdel]"),function(el){el.onclick=function(){var L=clone(sitCat());if(L.length<=1)return;L.splice(+el.getAttribute("data-scdel"),1);C.sitCat=L;saveCfg();renderCfg();render();};});
 if($("scAdd"))$("scAdd").onclick=function(){var L=clone(sitCat());L.push({id:"u"+Date.now().toString(36),d:"Nova situa\u00e7\u00e3o",c:"#7A726A",snk:"",t:"ambos"});C.sitCat=L;saveCfg();renderCfg();};
 if($("scReset"))$("scReset").onclick=function(){C.sitCat=null;saveCfg();renderCfg();render();toast("Situa\u00e7\u00f5es padr\u00e3o restauradas");};
 [].forEach.call(p.querySelectorAll("[data-tab]"),function(b){b.onclick=function(){S.cfgTab=b.getAttribute("data-tab");renderCfg();};});
 [].forEach.call(p.querySelectorAll("[data-in]"),function(e){var ev=(e.type==="range"||e.type==="color"||e.type==="text")?"input":"change";e.addEventListener(ev,function(){var k=e.getAttribute("data-in"),v=e.value;if(e.type==="number"||e.type==="range"||/Sec|Days|Rotate|Limit/.test(k))v=num(v);C[k]=v;saveCfg();render();if(e.type==="range"){e.nextSibling.textContent=k==="fs"?Math.round(v*100)+"%":v+"px";}if(k==="refreshSec"||k==="tvRotate")schedule();});});
 [].forEach.call(p.querySelectorAll("[data-seg]"),function(sg){[].forEach.call(sg.querySelectorAll("button"),function(b){b.onclick=function(){C[sg.getAttribute("data-seg")]=b.getAttribute("data-val");saveCfg();render();renderCfg();};});});
 [].forEach.call(p.querySelectorAll("[data-acc]"),function(b){b.onclick=function(){C.accent=b.getAttribute("data-acc");saveCfg();render();renderCfg();};});
 [].forEach.call(p.querySelectorAll("[data-chk]"),function(c){c.onchange=function(){setPath(c.getAttribute("data-chk"),c.checked);saveCfg();render();};});
 [].forEach.call(p.querySelectorAll("[data-sc]"),function(e){e.oninput=function(){C.statuses[e.getAttribute("data-sc")].color=e.value;saveCfg();render();};});
 [].forEach.call(p.querySelectorAll("[data-sl]"),function(e){e.oninput=function(){C.statuses[e.getAttribute("data-sl")].label=e.value;saveCfg();render();};});
 [].forEach.call(p.querySelectorAll("[data-sv]"),function(e){e.onchange=function(){C.statuses[e.getAttribute("data-sv")].hidden=!e.checked;saveCfg();render();};});
 [].forEach.call(p.querySelectorAll("[data-sf]"),function(e){e.onchange=function(){C.statuses[e.getAttribute("data-sf")].final=e.checked;saveCfg();render();};});
 [].forEach.call(p.querySelectorAll("[data-cv]"),function(e){e.onchange=function(){C.cols[+e.getAttribute("data-cv")][1]=e.checked?1:0;saveCfg();render();};});
 dragList("stL","data-sk",function(keys){keys.forEach(function(k,i){C.statuses[k].order=i;});saveCfg();render();renderCfg();});
 dragList("colL","data-ci",function(idx){C.cols=idx.map(function(i){return C.cols[+i];});saveCfg();render();renderCfg();});
 var lg=$("cLogo");if(lg)lg.onchange=function(){var f=lg.files[0];if(!f)return;if(f.size>400000){toast("Use uma imagem at\u00e9 400 KB");return;}var rd=new FileReader();rd.onload=function(){C.logo=rd.result;saveCfg();render();renderCfg();};rd.readAsDataURL(f);};
 if($("cLogoX"))$("cLogoX").onclick=function(){C.logo="";saveCfg();render();renderCfg();};
 if($("cExp"))$("cExp").onclick=function(){download("smartline-config.json",JSON.stringify(C,null,1),"application/json");};
 if($("cImp"))$("cImp").onchange=function(){var f=this.files[0];if(!f)return;var rd=new FileReader();rd.onload=function(){try{var o=JSON.parse(rd.result);localStorage.setItem(LS,JSON.stringify(o));C=loadCfg();render();renderCfg();schedule();toast("Configura\u00e7\u00e3o importada");}catch(e){toast("Arquivo inv\u00e1lido");}};rd.readAsText(f);};
 if($("cRst"))$("cRst").onclick=function(){var keep=C.map,res=C.resourceId;C=clone(DEF);C.map=keep;C.resourceId=res;syncStatuses();saveCfg();render();renderCfg();schedule();toast("Apar\u00eancia restaurada (mapeamento mantido)");};
 if($("pcSave"))$("pcSave").onclick=function(){REG.pecas=$("pcTx").value.split(/\r?\n/).map(function(l){var a=l.split(/[;\t]/);return {cod:(a[0]||"").trim().toUpperCase(),desc:(a.slice(1).join(" ")||"").trim()};}).filter(function(p){return p.cod;});regSave();renderCfg();toast(REG.pecas.length+" pe\u00e7as no cat\u00e1logo");};
 /* integra\u00e7\u00f5es */
 [].forEach.call(p.querySelectorAll("[data-igon]"),function(e){e.onchange=function(){var c=integCfg(e.getAttribute("data-igon"));c.on=e.checked;c.st="";saveCfg();renderCfg();};});
 [].forEach.call(p.querySelectorAll("[data-igf]"),function(e){e.onchange=function(){var a=e.getAttribute("data-igf").split(".");var c=integCfg(a[0]);c.v[a[1]]=e.value.trim();c.st="";saveCfg();};});
 [].forEach.call(p.querySelectorAll("[data-igt]"),function(e){e.onclick=function(){e.disabled=true;e.textContent="Testando...";integTest(e.getAttribute("data-igt"));};});
 /* equipe */
 [].forEach.call(p.querySelectorAll("[data-eqn]"),function(e){e.onchange=function(){C.equipe[+e.getAttribute("data-eqn")].nome=nm(e.value);saveCfg();render();};});
 [].forEach.call(p.querySelectorAll("[data-equ]"),function(e){e.onchange=function(){var q=C.equipe[+e.getAttribute("data-equ")];q.usuario=e.value.trim().toLowerCase();q.senha="";saveCfg();renderCfg();toast("Usu\u00e1rio alterado: defina a senha novamente");};});
 [].forEach.call(p.querySelectorAll("[data-eqs]"),function(e){e.onclick=function(){var q=C.equipe[+e.getAttribute("data-eqs")];var s1=prompt("Nova senha para "+q.nome+" (m\u00ednimo 4 caracteres):");if(s1==null)return;if(s1.length<4){toast("Senha muito curta");return;}var s2=prompt("Repita a senha:");if(s1!==s2){toast("As senhas n\u00e3o conferem");return;}var u=(q.usuario||userOf(q.nome)).toLowerCase();q.usuario=u;sha("syntech:"+u+":"+s1).then(function(x){q.senha=x;saveCfg();renderCfg();toast("Senha definida para "+q.nome);});};});
 [].forEach.call(p.querySelectorAll("[data-eqp]"),function(e){e.onchange=function(){C.equipe[+e.getAttribute("data-eqp")].papel=e.value;saveCfg();render();};});
 [].forEach.call(p.querySelectorAll("[data-eqc]"),function(e){e.onchange=function(){C.equipe[+e.getAttribute("data-eqc")].cod=e.value.replace(/\D/g,"");saveCfg();};});
 [].forEach.call(p.querySelectorAll("[data-eqx]"),function(e){e.onclick=function(){C.equipe.splice(+e.getAttribute("data-eqx"),1);saveCfg();render();renderCfg();};});
 if($("eqAdd"))$("eqAdd").onclick=function(){C.equipe=C.equipe||[];C.equipe.push({nome:"",cod:""});saveCfg();renderCfg();var L=p.querySelectorAll("[data-eqn]");if(L.length)L[L.length-1].focus();};
 if($("eqImp"))$("eqImp").onclick=function(){var cur=C.equipe||[],have={};cur.forEach(function(x){have[nm(x.nome)]=1;});equipeList().forEach(function(x){if(!have[x.nome])cur.push({nome:x.nome,cod:x.cod,papel:x.papel,usuario:userOf(x.nome)});});C.equipe=cur;saveCfg();renderCfg();toast(cur.length+" pessoas na equipe");};
 [].forEach.call(p.querySelectorAll("[data-wr]"),function(e){e.onchange=function(){C.wr[e.getAttribute("data-wr")]=e.value.trim();saveCfg();};});
 [].forEach.call(p.querySelectorAll('[data-seg="wrtipo"] button'),function(b){b.onclick=function(){C.wr.tipo=b.getAttribute("data-val");saveCfg();renderCfg();};});
 if($("wrFind"))$("wrFind").onclick=function(){if(!HAS_SNK){toast("Dispon\u00edvel s\u00f3 dentro do Sankhya");return;}var T=ident(C.map.cab.table);if(!T){toast('Mapeie a tabela da Ordem de Produ\u00e7\u00e3o primeiro');return;}
  q("SELECT NOMEINSTANCIA FROM TDDINS WHERE NOMETAB = "+sqlStr(T)+" ORDER BY NOMEINSTANCIA").then(function(rs){rs=rs.map(up);if(!rs.length){toast("Nenhuma inst\u00e2ncia para "+T);return;}C.wr.entity=rs[0].NOMEINSTANCIA;saveCfg();renderCfg();toast("Inst\u00e2ncia: "+C.wr.entity+(rs.length>1?" ("+rs.length+" encontradas)":""));}).catch(function(e){toast("Erro: "+e.message);});};
 /* dados */
 [].forEach.call(p.querySelectorAll("[data-tb]"),function(e){e.oninput=function(){C.map[e.getAttribute("data-tb")].table=e.value.toUpperCase().trim();};e.onkeydown=function(ev){if(ev.key==="Enter")findTables(e.getAttribute("data-tb"),e.value);};});
 [].forEach.call(p.querySelectorAll("[data-find]"),function(b){b.onclick=function(){var w=b.getAttribute("data-find");findTables(w,p.querySelector('[data-tb="'+w+'"]').value);};});
 [].forEach.call(p.querySelectorAll("[data-lf]"),function(b){b.onclick=function(){readFields(b.getAttribute("data-lf"),true);};});
 [].forEach.call(p.querySelectorAll("[data-pick]"),function(d){d.onclick=function(){C.map[MP.which].table=d.getAttribute("data-pick");readFields(MP.which,true);};});
 [].forEach.call(p.querySelectorAll("[data-mf]"),function(s){s.onchange=function(){var a=s.getAttribute("data-mf").split(".");C.map[a[0]][a[1]]=s.value;};});
 if($("mSave"))$("mSave").onclick=function(){if(!HAS_SNK){closeDr();return;}if(!mapOk()){toast("Preencha a tabela e os campos obrigat\u00f3rios (*) do cabe\u00e7alho");return;}C.statuses={};saveCfg();closeDr();load();};
}

/* ---------- export ---------- */
function download(name,content,type){var b=new Blob([content],{type:type});var a=document.createElement("a");a.href=URL.createObjectURL(b);a.download=name;document.body.appendChild(a);a.click();setTimeout(function(){URL.revokeObjectURL(a.href);a.remove();},500);}
function exportCSV(){
 var cols=C.cols.filter(function(c){return c[1]&&($$()||(c[0]!=="custo"&&c[0]!=="vlrserv"));}).map(function(c){return c[0];}),rows=sortRows(filtered());
 var esc=function(v){v=v==null?"":String(v);return /[;"\n]/.test(v)?'"'+v.replace(/"/g,'""')+'"':v;};
 var out=[cols.map(function(k){return COLDEF[k][0];}).join(";")].concat(rows.map(function(r){return cols.map(function(k){var v=cellVal(r,k);if(k==="data")v=fD(v);else if(typeof v==="number")v=String(v).replace(".",",");return esc(v);}).join(";");}));
 download("ops_"+iso(new Date())+".csv","\ufeff"+out.join("\r\n"),"text/csv;charset=utf-8");}

/* ---------- eventos ---------- */
function toggleTV(){var de=document.documentElement,on=!de.classList.contains("tv");de.classList.toggle("tv",on);if(on){S.pfAntes=C.perfil;if(C.tvColab)C.perfil="operador";}else if(S.pfAntes){C.perfil=S.pfAntes;S.pfAntes=null;}closeDr();if(on&&C.tvCycle&&!S.cycle){C.view="kanban";startCycle();}else if(!on&&S.cycle){stopCycle();render();}try{if(on&&de.requestFullscreen)de.requestFullscreen();else if(!on&&document.fullscreenElement)document.exitFullscreen();}catch(e){}schedule();render();toast(on?"Tela cheia: Esc ou F para sair":"Tela cheia desligada");}
document.addEventListener("fullscreenchange",function(){if(!document.fullscreenElement&&document.documentElement.classList.contains("tv"))toggleTV();});
document.addEventListener("click",function(e){
 var t=e.target,x;
 if((x=t.closest("#views button"))){C.view=x.getAttribute("data-v");if(C.view==="painel"){S.fx="";S.fSt={};S.onlyLate=false;if(S.cycle)stopCycle();}saveCfg();render();return;}
 if((x=t.closest("[data-sug]"))){e.stopPropagation();assign([x.getAttribute("data-sug")],x.getAttribute("data-who"));return;}
 if((x=t.closest("[data-ptab]"))){S.pTab=x.getAttribute("data-ptab");S.pLim=8;render();return;}
 if(t.closest("[data-pmore]")){S.pLim=(S.pLim||8)+8;render();return;}
 if(t.closest("[data-eqall]")){S.eqAll=!S.eqAll;render();return;}
 if((x=t.closest("[data-goe]"))){S.fSt={};S.fx="";S.fSt[x.getAttribute("data-goe")]=true;C.view="kanban";render();return;}
 if((x=t.closest("[data-fxg]"))){S.fSt={};S.onlyLate=false;S.fx=x.getAttribute("data-fxg");if(S.fx==="done")S.fx="done";C.view="andamento";render();return;}
 if(t.closest(".an-ck")){var ck=t.closest(".an-ck").querySelector("input");if(t.tagName!=="INPUT")ck.checked=!ck.checked;S.sel[ck.getAttribute("data-ck")]=ck.checked;render();return;}
 if(t.classList&&t.classList.contains("an-all")){var on=t.checked;[].forEach.call(document.querySelectorAll("[data-ck]"),function(c){S.sel[c.getAttribute("data-ck")]=on;});render();return;}
 if(t.closest("#bulkGo")){assign(Object.keys(S.sel).filter(function(k){return S.sel[k];}),$("bulkWho").value);return;}
 if((x=t.closest("[data-cal]"))){var dv=+x.getAttribute("data-cal"),b0=S.calM||new Date(today0().getFullYear(),today0().getMonth(),1);S.calM=dv?new Date(b0.getFullYear(),b0.getMonth()+dv,1):null;render();return;}
 if(t.closest("#fxClr")){S.fx="";render();return;}
 if(t.closest("#fxSem")){S.fx="semresp";render();return;}
 if(t.closest("#bulkClr")){S.sel={};render();return;}
 if(t.closest("#asgGo")){assign([t.closest("#asgGo").getAttribute("data-aop")],$("asgWho").value);return;}
 if((x=t.closest("[data-mq]"))){mqModal(x.getAttribute("data-mq"),x.getAttribute("data-mop"));return;}
 if(t.closest("#xlsGo")){exportXLSX();return;}
 if(t.closest("#mqAdd")){mqAddModal();return;}
 if(t.closest("#bNova")){novaOrdemModal();return;}
 if((x=t.closest("button[data-v]"))&&!t.closest("#views")){C.view=x.getAttribute("data-v");render();return;}
 if((x=t.closest("[data-upd]"))){updModal(x.getAttribute("data-upd"),x.getAttribute("data-ut")||"");return;}
 if((x=t.closest("[data-op]"))&&!t.closest("#dr")){openOP(x.getAttribute("data-op"));return;}
 if((x=t.closest(".chip[data-st]"))){var k=x.getAttribute("data-st");if(S.cycle)stopCycle();S.fSt[k]=!S.fSt[k];render();return;}
 if(t.closest("#bCyc")){if(S.cycle)stopCycle();else startCycle();render();return;}
 if((x=t.closest("[data-more]"))){var c=x.getAttribute("data-more");S["lim_"+c]=(S["lim_"+c]||C.kanbanLimit)+C.kanbanLimit;render();return;}
 if((x=t.closest(".ch[data-col]"))){var cc=x.getAttribute("data-col");S.colMin[cc]=!S.colMin[cc];render();return;}
 if((x=t.closest("th[data-sort]"))){var sk=x.getAttribute("data-sort");S.sort=S.sort[0]===sk?[sk,-S.sort[1]]:[sk,1];render();return;}
 if(t.closest("#bCm")){S.gestor=null;S.admin=false;setCm(true,null);return;}
 if((x=t.closest(".ch-t[data-who]"))){loginModal(x.getAttribute("data-who"));return;}
 if(t.closest("#cmBack")){S.cuTab="tudo";S.gestor=null;setCm(true,null);return;}
 if((x=t.closest("[data-cut]"))){S.cuTab=x.getAttribute("data-cut");render();return;}
 if((x=t.closest("[data-as]"))){S.andSort=x.getAttribute("data-as");render();return;}
 if(t.closest("#aMore")){S.andLim+=150;render();return;}
 if(t.closest("#gMore")){S.gridLimit+=300;render();return;}
 if((x=t.closest(".stn[data-go]"))){S.fSt={};S.fSt[x.getAttribute("data-go")]=true;C.view="kanban";render();return;}
 if((x=t.closest(".kpi.ck"))){var kk=x.getAttribute("data-k");S.fSt={};S.onlyLate=false;S.fx="";
  if(kk==="hoje"||kk==="semresp"){S.fx=kk;if(C.view!=="kanban"&&C.view!=="grade")C.view="andamento";render();return;}
  if(kk==="late"||kk==="crit")S.onlyLate=true;else if(kk==="open"||kk==="done"){stList().forEach(function(s){if(!!C.statuses[s].final===(kk==="done"))S.fSt[s]=true;});}
  render();return;}
 if(t.closest("#goMap")){openCfg("dados");return;}
 if(t.closest("#bCsv")){exportCSV();return;}
 if(t.closest("#bRef")){load();return;}
 if(t.closest("#bTv")){toggleTV();return;}
 if(t.closest("#bCfg")){if(podeConfigurar())openCfg();return;}
 if(t.closest("#ov")){closeDr();return;}
});
document.addEventListener("input",function(e){if(e.target.id==="cmQ"){S.cmQ=e.target.value;var ps=e.target.selectionStart;render();var f=$("cmQ");if(f){f.focus();f.setSelectionRange(ps,ps);}return;}if(e.target.id==="fq"){S.q=e.target.value;var pos=e.target.selectionStart;clearTimeout(S.qt);S.qt=setTimeout(function(){render();var f=$("fq");if(f){f.focus();f.setSelectionRange(pos,pos);}},180);}});
document.addEventListener("change",function(e){var id=e.target.id;
 if(e.target.hasAttribute&&e.target.hasAttribute("data-vq")){var op=e.target.getAttribute("data-vop"),L=maqDaOP({OP:op,_local:1}).slice();if(!REG.vinc[op])L=maqDaOP(S.rows.filter(function(r){return String(r.OP)===String(op);})[0]||{OP:op}).slice();var tg=e.target.getAttribute("data-vq");if(e.target.checked){if(L.indexOf(tg)<0)L.push(tg);}else L=L.filter(function(x){return x!==tg;});REG.vinc[op]=L;regSave();render();openOP(op);return;}
 if(id==="fper"){C.period=e.target.value;if(C.period==="custom"&&!C.dIni){var d=today0();d.setDate(d.getDate()-30);C.dIni=iso(d);C.dFim=iso(today0());}saveCfg();load();}
 else if(id==="fdi"||id==="fdf"){C[id==="fdi"?"dIni":"dFim"]=e.target.value;saveCfg();load();}
 else if(id==="femp"){S.fEmp=e.target.value;render();}
 else if(id==="flate"){S.onlyLate=e.target.checked;render();}
});
document.addEventListener("keydown",function(e){
 if(e.target.id==="fq"&&e.key==="Enter"&&/^\s*\d+\s*$/.test(e.target.value)){e.target.blur();findOP(e.target.value);return;}
 var tag=(e.target.tagName||"").toLowerCase();if(tag==="input"||tag==="select"||tag==="textarea"){if(e.key==="Escape"){e.target.blur();closeDr();}return;}
 if(e.key==="Escape"&&S.cm&&S.cmWho&&!$("dr").classList.contains("on")){setCm(true,null);return;}
 if(e.key==="Escape"){if(document.documentElement.classList.contains("tv")&&!$("dr").classList.contains("on"))toggleTV();else closeDr();}else if(e.key==="/"){e.preventDefault();var f=$("fq");if(f)f.focus();}
 else if(/^[1-6]$/.test(e.key)){C.view=["painel","andamento","kanban","calendario","maquinas","grade"][+e.key-1];saveCfg();render();}
 else if(e.key==="r"||e.key==="R")load();else if(e.key==="f"||e.key==="F")toggleTV();
});
setInterval(function(){$("clock").textContent=new Date().toLocaleTimeString("pt-BR");},1000);
$("clock").textContent=new Date().toLocaleTimeString("pt-BR");

S.cm=true;render();load();schedule();
(function(){var sp=$("splash");if(!sp)return;var red=window.matchMedia&&matchMedia("(prefers-reduced-motion: reduce)").matches;
 function bye(){sp.classList.add("out");setTimeout(function(){sp.remove();},450);}
 sp.addEventListener("click",bye);setTimeout(bye,red?300:2300);})();
})();

</script>
</body>
</html>
