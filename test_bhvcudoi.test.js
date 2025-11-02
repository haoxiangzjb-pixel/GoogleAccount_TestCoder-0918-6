import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import '@testing-library/jest-dom';
import Button from './Button';

describe('Button Component', () => {
  test('renders button with children text', () => {
    render(<Button>Click me</Button>);
    expect(screen.getByText('Click me')).toBeInTheDocument();
  });

  test('calls onClick handler when clicked', () => {
    const mockOnClick = jest.fn();
    render(<Button onClick={mockOnClick}>Click me</Button>);
    
    fireEvent.click(screen.getByTestId('test-button'));
    expect(mockOnClick).toHaveBeenCalledTimes(1);
  });

  test('is disabled when disabled prop is true', () => {
    render(<Button disabled={true}>Click me</Button>);
    const button = screen.getByTestId('test-button');
    expect(button).toBeDisabled();
  });

  test('is enabled when disabled prop is false', () => {
    render(<Button disabled={false}>Click me</Button>);
    const button = screen.getByTestId('test-button');
    expect(button).not.toBeDisabled();
  });

  test('does not call onClick when disabled', () => {
    const mockOnClick = jest.fn();
    render(
      <Button onClick={mockOnClick} disabled={true}>
        Click me
      </Button>
    );
    
    fireEvent.click(screen.getByTestId('test-button'));
    expect(mockOnClick).not.toHaveBeenCalled();
  });
});