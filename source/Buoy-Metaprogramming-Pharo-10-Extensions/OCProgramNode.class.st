Class {
  #name : 'OCProgramNode',
  #superclass : 'Object',
  #category : 'Buoy-Metaprogramming-Pharo-10-Extensions',
  #package : 'Buoy-Metaprogramming-Pharo-10-Extensions'
}

{ #category : 'accessing' }
OCProgramNode class >> formatterClass: aClass [

  ^ RBProgramNode formatterClass: aClass
]
