import React from 'react';

const Button = ({ onClick, children, disabled = false }) => {
  return (
    <button onClick={onClick} disabled={disabled} data-testid="test-button">
      {children}
    </button>
  );
};

export default Button;