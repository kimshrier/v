@[has_globals]
module main

struct Inner {
	depth int = 7
	list  []i64
}

struct Defaults {
mut:
	jobs   chan int
	number int = 3
	counts map[string]int
	list   []i64
	inner  Inner
	called int = only_called_by_a_default()
}

__global global_field_defaults Defaults

fn only_called_by_a_default() int {
	return 41
}

fn test_a_global_starts_with_the_defaults_of_its_fields() {
	assert global_field_defaults.number == 3
	assert global_field_defaults.inner.depth == 7
	assert global_field_defaults.called == 41
	assert global_field_defaults.inner.list.len == 0
	global_field_defaults.list << i64(1)
	global_field_defaults.list << i64(2)
	assert global_field_defaults.list == [i64(1), 2]
	global_field_defaults.counts['x'] = 4
	assert global_field_defaults.counts['x'] == 4
}

fn test_an_omitted_channel_has_no_buffer() {
	local := Defaults{}
	assert local.jobs.cap == 0
	assert global_field_defaults.jobs.cap == 0
}
