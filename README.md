========================================
Genvid SimpleDropShadow Construct3 Addon
========================================

## To use

Install the addon and apply it to your object or layers. Please, check
[Construct 3 Effects Documentation](https://www.construct.net/en/make-games/manuals/construct-3/project-primitives/objects/effects#internalH1Link2)
for how to use effects to gain the maximum performance.

## To develop

```
npx http-server src --cors
```

Because of the restricted CSP in Construct3, make sure to use http://localhost:8080/addon.json instead of 127.0.0.1.

## To build

```
cd src
7z a -tzip -r ..\Genvid_SimpleDropShadow.c3addon .
cd -
```
