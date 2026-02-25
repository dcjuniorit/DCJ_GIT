sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"zrisk/risks/test/integration/pages/RisksList",
	"zrisk/risks/test/integration/pages/RisksObjectPage"
], function (JourneyRunner, RisksList, RisksObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('zrisk/risks') + '/test/flpSandbox.html#zriskrisks-tile',
        pages: {
			onTheRisksList: RisksList,
			onTheRisksObjectPage: RisksObjectPage
        },
        async: true
    });

    return runner;
});

