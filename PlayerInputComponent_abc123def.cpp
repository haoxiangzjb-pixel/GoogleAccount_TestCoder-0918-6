// Fill out your copyright notice in the Description page of Project Settings.

#include "PlayerInputComponent_abc123def.h"
#include "Engine/Engine.h"


// Sets default values for this component's properties
UPlayerInputComponent_abc123def::UPlayerInputComponent_abc123def()
{
	// Set this component to be initialized when the game starts, and to be ticked every frame.
	// You can turn these features off to improve performance if you don't need them.
	PrimaryComponentTick.bCanEverTick = true;

	// ...
}


// Called when the game starts
void UPlayerInputComponent_abc123def::BeginPlay()
{
	Super::BeginPlay();

	// ...
	
}


// Called every frame
void UPlayerInputComponent_abc123def::TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction)
{
	Super::TickComponent(DeltaTime, TickType, ThisTickFunction);

	// ...
}

// Example input handling functions
void UPlayerInputComponent_abc123def::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	// Bind action events
	if (UInputAction* JumpAction = Cast<UInputAction>(GetDefaultMappingByName("Jump")))
	{
		PlayerInputComponent->BindAction(JumpAction, ETriggerEvent::Started, this, &UPlayerInputComponent_abc123def::Jump);
	}

	if (UInputAction* FireAction = Cast<UInputAction>(GetDefaultMappingByName("Fire")))
	{
		PlayerInputComponent->BindAction(FireAction, ETriggerEvent::Started, this, &UPlayerInputComponent_abc123def::Fire);
	}

	// Bind axis events
	if (UInputAxis* MoveForwardAxis = Cast<UInputAxis>(GetDefaultMappingByName("MoveForward")))
	{
		PlayerInputComponent->BindAxis(MoveForwardAxis, this, &UPlayerInputComponent_abc123def::MoveForward);
	}

	if (UInputAxis* MoveRightAxis = Cast<UInputAxis>(GetDefaultMappingByName("MoveRight")))
	{
		PlayerInputComponent->BindAxis(MoveRightAxis, this, &UPlayerInputComponent_abc123def::MoveRight);
	}
}

void UPlayerInputComponent_abc123def::Jump()
{
	// Handle jump input
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.5f, FColor::Yellow, TEXT("Jump input received!"));
	}
}

void UPlayerInputComponent_abc123def::Fire()
{
	// Handle fire input
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.5f, FColor::Red, TEXT("Fire input received!"));
	}
}

void UPlayerInputComponent_abc123def::MoveForward(float Value)
{
	// Handle forward movement input
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.5f, FColor::Green, FString::Printf(TEXT("Move Forward: %f"), Value));
	}
}

void UPlayerInputComponent_abc123def::MoveRight(float Value)
{
	// Handle right movement input
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.5f, FColor::Blue, FString::Printf(TEXT("Move Right: %f"), Value));
	}
}