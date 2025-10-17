#include "PlayerInputHandler.h"
#include "GameFramework/Character.h"
#include "GameFramework/Pawn.h"
#include "Engine/World.h"

APlayerInputHandler::APlayerInputHandler()
{
    // Set this pawn to call Tick() every frame
    PrimaryActorTick.bCanEverTick = true;
}

void APlayerInputHandler::SetupInputComponent()
{
    Super::SetupInputComponent();

    if (InputComponent)
    {
        // Bind movement actions
        InputComponent->BindAxis("MoveForward", this, &APlayerInputHandler::MoveForward);
        InputComponent->BindAxis("MoveRight", this, &APlayerInputHandler::MoveRight);
        InputComponent->BindAxis("LookUp", this, &APlayerInputHandler::LookUp);
        InputComponent->BindAxis("Turn", this, &APlayerInputHandler::Turn);

        // Bind action mappings
        InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler::Jump);
    }
}

void APlayerInputHandler::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);

    // Handle movement based on input
    APawn* ControlledPawn = GetPawn();
    if (ControlledPawn)
    {
        // Add movement input based on the current input values
        if (MovementInput.X != 0.0f)
        {
            ControlledPawn->AddMovementInput(GetActorForwardVector(), MovementInput.X);
        }
        
        if (MovementInput.Y != 0.0f)
        {
            ControlledPawn->AddMovementInput(GetActorRightVector(), MovementInput.Y);
        }
    }
}

void APlayerInputHandler::MoveForward(float Value)
{
    MovementInput.X = Value;
}

void APlayerInputHandler::MoveRight(float Value)
{
    MovementInput.Y = Value;
}

void APlayerInputHandler::LookUp(float Value)
{
    AddControllerPitchInput(Value);
}

void APlayerInputHandler::Turn(float Value)
{
    AddControllerYawInput(Value);
}

void APlayerInputHandler::Jump()
{
    APawn* ControlledPawn = GetPawn();
    if (ControlledPawn)
    {
        ACharacter* Character = Cast<ACharacter>(ControlledPawn);
        if (Character)
        {
            Character->Jump();
        }
    }
}