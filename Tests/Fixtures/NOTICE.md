# Notice

`openapi.json` in this folder is Docusign's description of its eSignature REST API, copied unchanged from
`esignature.rest.swagger-v2.1.json` on `master` of https://github.com/docusign/OpenAPI-Specifications. The weekly update (`.github/workflows/update.yml`) copies it again, from the address
in `source.json`, so the history of the file says when its copy was made.
It is licensed under the MIT License, the text of which is in `LICENSE`, unchanged from the repository;
the update stops when that text changes.

## Corrections

The generator reads the description with the corrections of `profile.json`. No correction changes what a call sends
or reads. The description was not compared with the code of Docusign's SDKs or server.

| Correction | Reason |
|---|---|
| `servers` is `https://{server}.docusign.net/restapi` | an account lives on the server of its region, given as its `base_uri` |
| `x-place` on every path below `/v2.1` | the calls are named without the version |
| `x-lists` on the paths that answer a collection | those calls are named `list` |

The profile also names steps (`account`, `envelope`), calls every `PUT` `update`, and renames two types.
