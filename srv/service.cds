using { ZRISK as my } from '../db/schema.cds';

@path : '/service/ZRISKService'
service ZRISKService
{
    annotate Miti with @restrict :
    [
        { grant : [ '*' ], to : [ 'RiskManager' ] },
        { grant : [ 'READ' ], to : [ 'RiskViewer' ] }
    ];

    annotate Risks with @restrict :
    [
        { grant : [ '*' ], to : [ 'RiskManager' ] },
        { grant : [ 'READ' ], to : [ 'RiskViewer' ] }
    ];

    @cds.redirection.target
    @odata.draft.enabled
    entity Risks as
        projection on my.Risks;

    @cds.redirection.target
    @odata.draft.enabled
    entity Miti as
        projection on my.Miti;
}

annotate ZRISKService with @requires :
[
    'authenticated-user',
    'RiskViewer',
    'RiskManager'
];
