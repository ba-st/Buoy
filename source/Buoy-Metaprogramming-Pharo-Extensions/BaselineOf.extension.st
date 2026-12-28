Extension { #name : 'BaselineOf' }

{ #category : '*Buoy-Metaprogramming-Pharo-Extensions' }
BaselineOf >> withSourceDirectoryReferenceDo: aBlock [
  "Attempts to identify the local source directory.
   This approach works across several Pharo versions and supports different loading mechanisms"

  self class environment at: #IceRepository ifPresent: [ :icebergRepository |
      | sources |
      sources := icebergRepository registry
                   detect: [ :repository | repository includesPackageNamed: self class name ]
                   ifFound: [ :repository | repository project sourceDirectoryReference ]
                   ifNone: [
                       | repository |
                       repository := self class package mcWorkingCopy repositoryGroup repositories
                                       detect: [ :each | each description beginsWith: 'tonel://' ].
                       ( repository description withoutPrefix: 'tonel://' ) asFileReference
                     ].
      aBlock value: sources
    ]
]
