wvCreateWindow
wvOpenFile -win $_nWave2 {/mnt/hgfs/RISCV_SingleCycle_VMWare/02_sim/dump.fsdb}
verdiDockWidgetDisplay -dock widgetDock_WelcomePage
verdiWindowWorkMode -win $_Verdi_1 -hardwareDebug
verdiDockWidgetSetCurTab -dock widgetDock_<Decl._Tree>
verdiDockWidgetSetCurTab -dock widgetDock_<Inst._Tree>
wvCreateWindow
wvCreateWindow
debExit
