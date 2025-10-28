// Fill out your copyright notice in the Description page of Project Settings.

#pragma once

#include "CoreMinimal.h"
#include "Components/ActorComponent.h"
#include "InputAction.h"
#include "InputAxis.h"
#include "PlayerInputComponent_abc123def.generated.h"


UCLASS( ClassGroup=(Custom), meta=(BlueprintSpawnableComponent) )
class UPlayerInputComponent_abc123def : public UActorComponent
{
	GENERATED_BODY()

public:	
	// Sets default values for this component's properties
	UPlayerInputComponent_abc123def();

protected:
	// Called when the game starts
	virtual void BeginPlay() override;

public:	
	// Called every frame
	virtual void TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction) override;

	// Function to setup player input component
	void SetupPlayerInputComponent(class UInputComponent* PlayerInputComponent);

	// Input handling functions
	void Jump();
	void Fire();
	void MoveForward(float Value);
	void MoveRight(float Value);
};