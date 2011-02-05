// This help file was automatically generated using helpupdate
// PLEASE DO NOT EDIT
demopath = get_absolute_file_path("NISP.dem.gateway.sce");
subdemolist = [
"product_naive", "product_naive.sce"; ..
"product_hommasaltelli", "product_hommasaltelli.sce"; ..
"polychaos_product2", "polychaos_product2.sce"; ..
"polychaos_product", "polychaos_product.sce"; ..
"polychaos_ishigamimetamodel", "polychaos_ishigamimetamodel.sce"; ..
"polychaos_ishigami", "polychaos_ishigami.sce"; ..
"nisp_verboselevelset", "nisp_verboselevelset.sce"; ..
"nisp_verboselevelget", "nisp_verboselevelget.sce"; ..
"nisp_startup", "nisp_startup.sce"; ..
"nisp_sobolsa", "nisp_sobolsa.sce"; ..
"nisp_shutdown", "nisp_shutdown.sce"; ..
"nisp_printall", "nisp_printall.sce"; ..
"nisp_lognormalpdf", "nisp_lognormalpdf.sce"; ..
"nisp_lognormalinv", "nisp_lognormalinv.sce"; ..
"nisp_lognormalcdf", "nisp_lognormalcdf.sce"; ..
"nisp_initseed", "nisp_initseed.sce"; ..
"nisp_getpath", "nisp_getpath.sce"; ..
"nisp_exppdf", "nisp_exppdf.sce"; ..
"nisp_expinv", "nisp_expinv.sce"; ..
"nisp_expcdf", "nisp_expcdf.sce"; ..
"nisp_erfcinv", "nisp_erfcinv.sce"; ..
"nisp_destroyall", "nisp_destroyall.sce"; ..
"nisp_cov", "nisp_cov.sce"; ..
"nisp_corrcoef", "nisp_corrcoef.sce"; ..
"nisp_buildlhs", "nisp_buildlhs.sce"; ..
"ishigami_hommasaltelli", "ishigami_hommasaltelli.sce"; ..
"demo_setrandvar_Sobol", "demo_setrandvar_Sobol.sce"; ..
"demo_setrandvar_quadrature", "demo_setrandvar_quadrature.sce"; ..
"demo_setrandvar_petras", "demo_setrandvar_petras.sce"; ..
"demo_setrandvar_mc", "demo_setrandvar_mc.sce"; ..
"demo_setrandvar_lhsmaxmin", "demo_setrandvar_lhsmaxmin.sce"; ..
"demo_setrandvar_lhs2", "demo_setrandvar_lhs2.sce"; ..
"demo_setrandvar_lhs", "demo_setrandvar_lhs.sce"; ..
"demo_setrandvar1", "demo_setrandvar1.sce"; ..
"demo_randvar3", "demo_randvar3.sce"; ..
"demo_randvar2", "demo_randvar2.sce"; ..
"demo_randvar1", "demo_randvar1.sce"; ..
"demo_build_LHS", "demo_build_LHS.sce"; ..
"AxialStressedBeam", "AxialStressedBeam.sce"; ..
"affine_SRC_scatter", "affine_SRC_scatter.sce"; ..
];
subdemolist(:,2) = demopath + subdemolist(:,2)
