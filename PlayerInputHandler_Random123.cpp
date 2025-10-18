#include "PlayerInputHandler.h"
#include "GameFramework/Character.h"
#include "GameFramework/PlayerController.h"
#include "GameFramework/InputComponent.h"
#include "Components/InputComponent.h"

// Constructor
APlayerInputHandler::APlayerInputHandler()
{
    // Enable ticking
    PrimaryActorTick.bCanEverTick = true;
}

// Setup input component
void APlayerInputHandler::SetupInputComponent()
{
    Super::SetupInputComponent();

    if (UInputComponent* PlayerInputComponent = Cast<UInputComponent>(InputComponent))
    {
        // Set up movement bindings
        PlayerInputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
        PlayerInputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
        PlayerInputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);
        PlayerInputComponent->BindAxis("Turn", this, &APlayerInputHandler::Turn);

        // Set up action bindings
        PlayerInputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
        PlayerInputComponent->BindAction("Sprint", IE_Pressed, this, &APlayerInputHandler::StartSprinting);
        PlayerInputComponent->BindAction("Sprint", IE_Released, this, &APlayerInputHandler::StopSprinting);
    }
}

// Movement functions
void APlayerInputHandler::MoveForward(float Value)
{
    if (Value != 0.0f)
    {
        MoveForwardValue = Value;
        
        // Get the owning character to apply movement
        APawn* ControlledPawn = GetPawn();
        if (ControlledPawn != nullptr)
        {
            // Find the forward direction
            FVector Forward = GetControlRotation().Vector();
            Forward.Z = 0.0f;
            Forward = Forward.GetSafeNormal();
            
            ControlledPawn->AddMovementInput(Forward, Value);
        }
    }
}

void APlayerInputHandler::MoveRight(float Value)
{
    if (Value != 0.0f)
    {
        MoveRightValue = Value;
        
        // Get the owning character to apply movement
        APawn* ControlledPawn = GetPawn();
        if (ControlledPawn != nullptr)
        {
            // Find the right direction
            FRotator ControlRotation = GetControlRotation();
            ControlRotation.Pitch = 0.0f;
            ControlRotation.Roll = 0.0f;
            
            FVector Right = FRotationMatrix(ControlRotation).GetScaledAxis(EAxis::Y);
            
            ControlledPawn->AddMovementInput(Right, Value);
        }
    }
}

// Look functions
void APlayerInputHandler::LookUp(float Value)
{
    if (Value != 0.0f)
    {
        AddPitchInput(Value);
    }
}

void APlayerInputHandler::Turn(float Value)
{
    if (Value != 0.0f)
    {
        AddYawInput(Value);
    }
}

// Action functions
void APlayerInputHandler::Jump()
{
    APawn* ControlledPawn = GetPawn();
    if (ControlledPawn != nullptr)
    {
        ControlledPawn->Jump();
    }
}

void APlayerInputHandler::StartSprinting()
{
    // Add sprinting logic here
    // For example, increase movement speed
    APawn* ControlledPawn = GetPawn();
    if (ACharacter* Character = Cast<ACharacter>(ControlledPawn))
    {
        Character->GetCharacterMovement()->MaxWalkSpeed *= 1.5f; // Increase speed by 50%
    }
}

void APlayerInputHandler::StopSprinting()
{
    // Revert to normal speed
    APawn* ControlledPawn = GetPawn();
    if (ACharacter* Character = Cast<ACharacter>(ControlledPawn))
    {
        Character->GetCharacterMovement()->MaxWalkSpeed /= 1.5f; // Revert to normal speed
    }
}