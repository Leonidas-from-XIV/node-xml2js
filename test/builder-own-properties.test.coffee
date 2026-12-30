xml2js = require '../lib/xml2js'
assert = require 'assert'

build = (obj) ->
  builder = new xml2js.Builder headless: true, renderOpts: pretty: false
  builder.buildObject obj

module.exports =
  'test builder ignores inherited attributes': (test) ->
    attrs = Object.create inherited: 'unexpected'
    attrs.id = 'a&b'
    assert.strictEqual build(root: $: attrs), '<root id="a&amp;b"/>'
    assert.deepEqual Object.keys(attrs), ['id']
    test.finish()

  'test builder ignores inherited properties of array entries': (test) ->
    child = Object.create inherited: 'unexpected'
    child.item = 'kept'
    assert.strictEqual build(root: [child]), '<root><item>kept</item></root>'
    assert.deepEqual Object.keys(child), ['item']
    test.finish()

  'test builder accepts null-prototype attributes and array entries': (test) ->
    attrs = Object.create null
    attrs.id = '123'
    child = Object.create null
    child.item = 'kept'
    assert.strictEqual build(root: $: attrs), '<root id="123"/>'
    assert.strictEqual build(root: [child]), '<root><item>kept</item></root>'
    test.finish()

  'test builder preserves own properties named hasOwnProperty': (test) ->
    attrs = hasOwnProperty: 'attribute'
    child = hasOwnProperty: 'element'
    assert.strictEqual build(root: $: attrs), '<root hasOwnProperty="attribute"/>'
    assert.strictEqual build(root: [child]), '<root><hasOwnProperty>element</hasOwnProperty></root>'
    test.finish()
