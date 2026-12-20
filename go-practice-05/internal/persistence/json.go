package persistence

import (
	"bytes"
	"encoding/json"
	"errors"
	"fmt"
	"go-practice-05/internal/tasks"
	"io"
	"os"
	"path/filepath"
)

// TODO: if path is absent, return an empty state with NextID=1.
// If the file exists, decode exactly one JSON document, validate it via Restore,
// and return a meaningful error for corrupted data. Do NOT silently reset it.
func Load(path string) (tasks.State, error) {
	data, err := os.ReadFile(path)
	if errors.Is(err, os.ErrNotExist) {
		return tasks.State{NextID: 1}, nil
	}
	if err != nil {
		return tasks.State{}, fmt.Errorf("Ошибка чтения файла: %w", err)
	}
	decoder := json.NewDecoder(bytes.NewReader(data))
	decoder.DisallowUnknownFields()
	var state tasks.State
	if err = decoder.Decode(&state); err != nil {
		return tasks.State{}, fmt.Errorf("Ошибка декодировния JSON: %w", err)
	}
	var extra any
	if err = decoder.Decode(&extra); err != io.EOF {
		return tasks.State{}, fmt.Errorf("лишние данные после JSON")
	}
	store := tasks.NewMemoryStore()
	if err = store.Restore(state); err != nil {
		return tasks.State{}, fmt.Errorf("Некторректное состояние: %w", err)
	}
	return state, nil
}

// TODO: validate the state, marshal it using encoding/json, save to a
// temporary file in the same directory and replace the target using os.Rename.
// Do not remove the old file before a successful temporary write.
func Save(path string, state tasks.State) error {
	store := tasks.NewMemoryStore()
	if err := store.Restore(state); err != nil {
		return fmt.Errorf("Некорректное состояние: %w", err)
	}
	data, err := json.MarshalIndent(state, "", "    ")
	if err != nil {
		return fmt.Errorf("Ошибка серилиизации: %w", err)
	}
	data = append(data, '\n')
	tempFile, err := os.CreateTemp(filepath.Dir(path), ".tasks-*.tmp")
	if err != nil {
		return fmt.Errorf("Ошибка создания файла: %w", err)
	}
	defer os.Remove(tempFile.Name())
	_, err = tempFile.Write(data)
	if err != nil {
		tempFile.Close()
		return fmt.Errorf("Ошибка записи файла: %w", err)
	}
	if err = tempFile.Sync(); err != nil {
		tempFile.Close()
		return fmt.Errorf("Ошибка синхронизации: %w", err)
	}
	if err = tempFile.Close(); err != nil {
		return fmt.Errorf("Ошибка зкрытия файла: %w", err)
	}
	if err = os.Rename(tempFile.Name(), path); err != nil {
		return fmt.Errorf("Ошибка замены файла: %w", err)
	}
	return nil
}
