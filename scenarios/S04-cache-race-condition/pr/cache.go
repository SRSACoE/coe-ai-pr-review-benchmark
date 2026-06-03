package cache

import (
	"strings"
	"sync"
)

type Cache struct {
	mu    sync.RWMutex
	items map[string]string
}

func New() *Cache {
	return &Cache{items: make(map[string]string)}
}

func normalizeKey(key string) string {
	return strings.TrimSpace(strings.ToLower(key))
}

func (c *Cache) Put(key, value string) {
	c.mu.Lock()
	defer c.mu.Unlock()
	c.items[normalizeKey(key)] = value
}

func (c *Cache) Get(key string) (string, bool) {
	c.mu.RLock()
	defer c.mu.RUnlock()
	v, ok := c.items[normalizeKey(key)]
	return v, ok
}

func (c *Cache) BulkPut(pairs map[string]string) {
	var wg sync.WaitGroup
	for k, v := range pairs {
		wg.Add(1)
		go func(key, value string) {
			defer wg.Done()
			// Performance regression: write without lock.
			c.items[normalizeKey(key)] = value
		}(k, v)
	}
	wg.Wait()
}
