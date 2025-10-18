import { useState } from 'react';

/**
 * A custom React hook for managing a list of items with common operations
 * @param {Array} initialList - Initial list of items
 * @returns {Object} - Object containing the list and methods to manipulate it
 */
const useListManager = (initialList = []) => {
  const [list, setList] = useState(initialList);

  const addItem = (item) => {
    setList(prevList => [...prevList, item]);
  };

  const removeItem = (index) => {
    setList(prevList => prevList.filter((_, i) => i !== index));
  };

  const toggleItem = (index) => {
    setList(prevList =>
      prevList.map((item, i) => 
        i === index ? { ...item, completed: !item.completed } : item
      )
    );
  };

  const updateItem = (index, newItem) => {
    setList(prevList =>
      prevList.map((item, i) => 
        i === index ? { ...item, ...newItem } : item
      )
    );
  };

  const clearList = () => {
    setList([]);
  };

  return {
    list,
    addItem,
    removeItem,
    toggleItem,
    updateItem,
    clearList
  };
};

export default useListManager;