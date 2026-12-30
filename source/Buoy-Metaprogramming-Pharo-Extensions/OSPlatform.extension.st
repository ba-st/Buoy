Extension { #name : 'OSPlatform' }

{ #category : '*Buoy-Metaprogramming-Pharo-Extensions' }
OSPlatform >> environmentAt: aVariableName ifPresent: aBlock ifAbsent: anAbsentBlock [

  ^ OSEnvironment current at: aVariableName ifPresent: aBlock ifAbsent: anAbsentBlock
]

{ #category : '*Buoy-Metaprogramming-Pharo-Extensions' }
OSPlatform >> environmentAt: variableName put: value [

  OSEnvironment current at: variableName put: value
]

{ #category : '*Buoy-Metaprogramming-Pharo-Extensions' }
OSPlatform >> removeEnvironmentKey: variableName [

  OSEnvironment current removeKey: variableName
]
