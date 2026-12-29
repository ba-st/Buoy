Class {
	#name : 'TimeExtensionsTest',
	#superclass : 'TestCase',
	#category : 'Buoy-Chronology-Tests',
	#package : 'Buoy-Chronology-Tests'
}

{ #category : 'private' }
TimeExtensionsTest >> microsecondsSince1901 [

  | epoch |
  epoch := DateAndTime
             year: 1901
             month: 1
             day: 1
             hour: 0
             minute: 0
             second: 0
             offset: ( Duration seconds: 0 ).
  ^ ( DateAndTime now - epoch ) asSeconds truncated * 1000000
]

{ #category : 'tests' }
TimeExtensionsTest >> testMicrosecondClockValue [

  | before value after |
  before := self microsecondsSince1901.
  value := Time microsecondClockValue.
  after := self microsecondsSince1901 + 1000000.

  self
    assert: value isInteger;
    assert: ( value between: before and: after )
]

{ #category : 'tests' }
TimeExtensionsTest >> testMicrosecondClockValueDoesNotGoBack [

  | first second |
  first := Time microsecondClockValue.
  second := Time microsecondClockValue.

  self assert: second >= first
]
