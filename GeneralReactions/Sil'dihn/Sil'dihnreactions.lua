local tbl = 
{
	
	{
		data = 
		{
			displayPath = "",
			name = "Fight Timer",
			uuid = "5e830799-3058-0b5d-950c-b30352673249",
		},
		inheritanceRoot = "Fight Timer",
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Sildihn criterion",
			uuid = "9afcf7c6-965e-530c-a577-6c6159f0d771",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Sildihn criterion",
			name = "Trash",
			uuid = "acb0b08b-6777-444d-b44a-2c5c71966894",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "12671f04-ff46-c4ce-8671-ca5d9dff6fdd",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Trash",
						uuid = "7af6e528-d7e2-22fb-841e-da51f4e5239c",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 3000,
						alertPriority = 3,
						alertScale = 0.9,
						alertTTS = true,
						alertText = "In",
						conditions = 
						{
							
							{
								"4cea36e9-c7ce-167a-bf82-abad0b8e93c4",
								true,
							},
							
							{
								"b2cadf11-08e4-4565-9c3b-c8e557426d06",
								true,
							},
							
							{
								"2098ebb2-ef28-4c7b-a1bc-a373b833ef3c",
								true,
							},
						},
						displayPath = "Sildihn criterion/Trash",
						name = "In",
						uuid = "d086c2a4-9ec1-f3a0-908b-3c1134060c05",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "0d2e9671-1b0c-fd8c-a7a0-d35e7ccb5f87",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Trash",
						uuid = "97797530-65ed-42b0-a9ab-e9510c2ae2b1",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sil'dihn map",
						uuid = "4cea36e9-c7ce-167a-bf82-abad0b8e93c4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						eventArgOptionType = 2,
						eventEntityContentID = 11514,
						name = "[Alert] Belladonna",
						uuid = "b2cadf11-08e4-4565-9c3b-c8e557426d06",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 31072,
						name = "Atropine Spore",
						spellIDList = 
						{
							31072,
							31096,
						},
						uuid = "2098ebb2-ef28-4c7b-a1bc-a373b833ef3c",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Trash",
			eventType = 3,
			name = "[Alert] Belladonna - Atropine Spore",
			uuid = "4bf875e6-016b-0bd9-ae80-d4c570dc04e8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "58629046-fca8-d8d6-a773-4779f54faf75",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Trash",
						uuid = "1924cdb8-d21c-29ae-93a1-c4f43f65bf83",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 3000,
						alertPriority = 3,
						alertScale = 0.9,
						alertTTS = true,
						alertText = "Out",
						conditions = 
						{
							
							{
								"7952754c-398e-2caf-a5f9-cb679d7c8d5d",
								true,
							},
							
							{
								"f76f82e3-a25b-e302-a097-711414caa4f9",
								true,
							},
							
							{
								"06f8d3a9-36de-c2d4-94d0-9bda69228287",
								true,
							},
						},
						displayPath = "Sildihn criterion/Trash",
						name = "Out",
						uuid = "24d54d4c-60ff-9c76-b400-69e1b2895d35",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "3a473ad1-d5cd-6f94-a084-f58d5d747660",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Trash",
						uuid = "761e0304-704d-f7e7-bece-e84cc133c593",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sil'dihn map",
						uuid = "7952754c-398e-2caf-a5f9-cb679d7c8d5d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						eventArgOptionType = 2,
						eventEntityContentID = 11513,
						name = "[Alert] Dryad",
						uuid = "f76f82e3-a25b-e302-a097-711414caa4f9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 31063,
						name = "Arboreal Storm",
						spellIDList = 
						{
							31063,
							31087,
						},
						uuid = "06f8d3a9-36de-c2d4-94d0-9bda69228287",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Trash",
			eventType = 3,
			name = "[Alert] Dryad - Arboreal Storm",
			uuid = "7bb0be99-6a3d-43dd-acbc-79d01fc27619",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "3387d5ef-8afe-5e79-9fd9-3bf524049f96",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Trash",
						uuid = "87122cb7-d699-cd8f-aa94-75bdb86562e2",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 3000,
						alertPriority = 3,
						alertScale = 0.89999997615814,
						alertTTS = true,
						alertText = "Dodge",
						conditions = 
						{
							
							{
								"29d892e0-1ecd-ac16-afe5-02b19c9ff1a9",
								true,
							},
							
							{
								"4da208c7-80ce-fcb9-ae2e-dfd3e0127600",
								true,
							},
							
							{
								"babc77cb-b5ca-65ba-80d5-79922ca23279",
								true,
							},
						},
						displayPath = "Sildihn criterion/Trash",
						name = "Dodge",
						uuid = "3cd4b693-ef8c-88ec-9ea1-8119b417c371",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "42829958-cef4-74cb-b652-ace0f57a1679",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Trash",
						uuid = "5109c16b-bb30-b14a-a7a0-6b35eaa45d9a",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sil'dihn map",
						uuid = "29d892e0-1ecd-ac16-afe5-02b19c9ff1a9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						eventArgOptionType = 2,
						eventEntityContentID = 11512,
						name = "[Alert] Sapria",
						uuid = "4da208c7-80ce-fcb9-ae2e-dfd3e0127600",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 31071,
						name = "Bloody Caress",
						spellIDList = 
						{
							31071,
							31095,
						},
						uuid = "babc77cb-b5ca-65ba-80d5-79922ca23279",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Trash",
			eventType = 3,
			name = "[Alert] Sapria - Bloody Caress",
			uuid = "91cc8a21-d1de-2a80-8c07-f4bba5f9fd04",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "53d24571-21bb-9b78-9774-7375420505d5",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Trash",
						uuid = "bb9528b8-f8d6-e3b7-9a83-6c4ea275a464",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 3000,
						alertPriority = 3,
						alertScale = 0.9,
						alertTTS = true,
						alertText = "Dodge",
						conditions = 
						{
							
							{
								"6340d4e2-fc28-f9af-81fc-1bed8812e755",
								true,
							},
							
							{
								"cc7a793f-0f0c-50ca-8ca6-8ee83cbca28f",
								true,
							},
							
							{
								"ba77ec7d-66ae-0029-83f6-a341e0dc4bbf",
								true,
							},
						},
						displayPath = "Sildihn criterion/Trash",
						name = "Dodge",
						uuid = "fbbf07ed-b259-7afd-9b9f-375df6f8ee62",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "43743421-bc7e-871c-a397-ea5c9eae2856",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Trash",
						uuid = "175dd64a-fec0-297e-8f03-d2dc40787f5f",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sil'dihn map",
						uuid = "6340d4e2-fc28-f9af-81fc-1bed8812e755",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						eventArgOptionType = 2,
						eventEntityContentID = 11511,
						name = "[Alert] Udumbara",
						uuid = "cc7a793f-0f0c-50ca-8ca6-8ee83cbca28f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 31069,
						name = "Honeyed Front",
						spellIDList = 
						{
							31069,
							31093,
						},
						uuid = "ba77ec7d-66ae-0029-83f6-a341e0dc4bbf",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Trash",
			eventType = 3,
			name = "[Alert] Udumbara - Honeyed Front",
			uuid = "f67b2471-c6cf-6390-b3a6-0200e858debc",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "d740f1bd-e625-a8a5-8cee-8313e01aff02",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Trash",
						uuid = "5810a789-6eba-7a10-9b32-4d232888bb7b",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 3000,
						alertPriority = 3,
						alertScale = 0.9,
						alertTTS = true,
						alertText = "Dodge",
						conditions = 
						{
							
							{
								"83bb8aa9-ffa3-b2c3-a9c5-108cad4b7dfd",
								true,
							},
							
							{
								"66fd8e53-cee1-fdc7-bd39-6cfec94b9d16",
								true,
							},
							
							{
								"7d5055b9-eac4-2127-a887-b66fbb886a12",
								true,
							},
						},
						displayPath = "Sildihn criterion/Trash",
						name = "Dodge",
						uuid = "be86a262-e84a-85b4-8e76-7fb822c63a64",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "d94e7af1-7396-95ed-a7e8-88e9fd139310",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Trash",
						uuid = "2ee8d9d4-2a7d-156e-b242-6e4b821a282c",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sil'dihn map",
						uuid = "83bb8aa9-ffa3-b2c3-a9c5-108cad4b7dfd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						eventArgOptionType = 2,
						eventEntityContentID = 11510,
						name = "[Alert] Kaluk",
						uuid = "66fd8e53-cee1-fdc7-bd39-6cfec94b9d16",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 31077,
						name = "Creeping Ivy",
						spellIDList = 
						{
							31077,
							31101,
						},
						uuid = "7d5055b9-eac4-2127-a887-b66fbb886a12",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Trash",
			eventType = 3,
			name = "[Alert] Kaluk - Creeping Ivy",
			uuid = "89d58482-40de-c6a8-b945-f8d0bb7314cf",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "bd8b43e7-e379-0665-8ac0-ff8a6e56c2f1",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Trash",
						uuid = "96fc3de6-7e5a-8619-b8cf-77476b3f0da2",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 3000,
						alertPriority = 3,
						alertScale = 0.89999997615814,
						alertTTS = true,
						alertText = "Look away",
						conditions = 
						{
							
							{
								"62c939ec-8579-7bee-8c63-3375c73e21f5",
								true,
							},
							
							{
								"1c3c7e01-c59e-2f00-9bb7-78f139eaac4c",
								true,
							},
							
							{
								"fa730ddf-95fe-8710-b56a-db35daf78001",
								true,
							},
						},
						displayPath = "Sildihn criterion/Trash",
						name = "Look away",
						uuid = "a10513cf-2a98-77e4-aad8-13e6e480e77b",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "1b85ec9a-fa24-3b89-bcb2-c7ed72191a95",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Trash",
						uuid = "bea7d193-e538-8f83-908d-25758aeb6246",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sil'dihn map",
						uuid = "62c939ec-8579-7bee-8c63-3375c73e21f5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						eventArgOptionType = 2,
						eventEntityContentID = 11514,
						name = "[Alert] Belladonna",
						uuid = "1c3c7e01-c59e-2f00-9bb7-78f139eaac4c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 31073,
						name = "Frond Affront",
						spellIDList = 
						{
							31073,
							31097,
						},
						uuid = "fa730ddf-95fe-8710-b56a-db35daf78001",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Trash",
			eventType = 3,
			name = "[Alert] Belladonna - Frond Affront",
			uuid = "a3258c8a-9b32-163e-ba79-7363a5d02e6f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "6535fbbd-e0a7-d67b-b49d-bf54e9f3d915",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Trash",
						uuid = "c5d652b3-ca94-2104-853b-18b4e1bc51f6",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 3000,
						alertPriority = 3,
						alertScale = 0.89999997615814,
						alertTTS = true,
						alertText = "Dodge",
						conditions = 
						{
							
							{
								"a37fa924-0e1b-ac5e-9ab0-e14ea3415fd4",
								true,
							},
							
							{
								"d8b5c9f1-3e96-e504-a1ad-48876b81a311",
								true,
							},
							
							{
								"159ca91e-8274-f32f-a37e-7986f711e543",
								true,
							},
						},
						displayPath = "Sildihn criterion/Trash",
						name = "Dodge",
						uuid = "7de56c87-96f4-0ea8-b1ad-adfa65a76877",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "2632d002-74e4-e2ef-9a2d-aa9b00924820",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Trash",
						uuid = "223e2292-1ecb-a210-ab68-e8dcfbb56bac",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sil'dihn map",
						uuid = "a37fa924-0e1b-ac5e-9ab0-e14ea3415fd4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						eventArgOptionType = 2,
						eventEntityContentID = 11510,
						name = "[Alert] Kaluk",
						uuid = "d8b5c9f1-3e96-e504-a1ad-48876b81a311",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Left/Right Sweep",
						spellIDList = 
						{
							31075,
							31076,
							31099,
							31100,
						},
						uuid = "159ca91e-8274-f32f-a37e-7986f711e543",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Trash",
			eventType = 3,
			name = "[Alert] Kaluk - Left/Right Sweep",
			uuid = "0da61964-ddab-6a89-8b81-a26653992fcc",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "c32d27aa-f823-69e9-b72e-4c7ada4ea555",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Trash",
						uuid = "485dd767-e527-9c74-823f-8fbdb657c131",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 3000,
						alertPriority = 3,
						alertScale = 0.9,
						alertTTS = true,
						alertText = "Dodge",
						conditions = 
						{
							
							{
								"0f1b3192-3bac-1079-a181-18da8fa4b714",
								true,
							},
							
							{
								"f65ef2cd-3055-c92d-8e11-9c78d1b650c9",
								true,
							},
							
							{
								"e5f7ba28-ae6c-8b58-958b-0a43049a6616",
								true,
							},
						},
						displayPath = "Sildihn criterion/Trash",
						name = "Dodge",
						uuid = "d0d25632-1c63-14d0-a8e9-36e671c5b014",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "d99be7c0-d25d-b05f-abc5-7d4e33097ca9",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Trash",
						uuid = "4279f65a-e98b-96c0-942e-2239046acb3e",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sil'dihn map",
						uuid = "0f1b3192-3bac-1079-a181-18da8fa4b714",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						eventArgOptionType = 2,
						eventEntityContentID = 11511,
						name = "[Alert] Udumbara",
						uuid = "f65ef2cd-3055-c92d-8e11-9c78d1b650c9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Trash",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Honeyed Left/Right",
						spellIDList = 
						{
							31067,
							31068,
							31091,
							31092,
						},
						uuid = "e5f7ba28-ae6c-8b58-958b-0a43049a6616",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Trash",
			eventType = 3,
			name = "[Alert] Udumbara - Honeyed Left/Right",
			uuid = "8b64b2d1-ccc1-2d23-a776-081df8fdf43a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e then self.used=true;return end\nlocal a\nfor _,v in ipairs(Argus.getCurrentAOEs()) do\n if v.entityID==eventArgs.entityID and v.aoeID==eventArgs.spellID then a=v;break end\nend\nif not a then self.used=true;return end\nlocal id=eventArgs.spellID\nif id>=31087 then id=id-24 end\nlocal radius,angle,inner\nif id==31063 then radius=12\nelseif id==31064 or id==31065 or id==31066 then radius=6\nelseif id==31067 or id==31068 then radius=30;angle=math.pi\nelseif id==31069 then radius=30;angle=math.pi*2/3\nelseif id==31071 then radius=12;angle=math.pi*2/3\nelseif id==31072 then radius=40;inner=10\nelseif id==31075 or id==31076 then radius=30;angle=math.pi*7/6\nelseif id==31077 then radius=10;angle=math.pi/2\nelseif id==31078 then radius=10\nelseif id==31082 then radius=12;angle=math.pi/2\nend\nif not radius then self.used=true;return end\nlocal ms=math.max(1,(e.castinginfo.casttime-e.castinginfo.channeltime+.3)*1000)\nlocal drawer=TensorCore.getStaticDrawer(0x403333FF,2)\nif inner then drawer:addTimedDonut(ms,a.x,a.y+.05,a.z,inner,radius,0,false,true)\nelseif angle then drawer:addTimedCone(ms,a.x,a.y+.05,a.z,radius,angle,a.heading,0,false,true)\nelse drawer:addTimedCircle(ms,a.x,a.y+.05,a.z,radius,0,false,true) end\nAnyoneCore.addWorldTextCountdown(ms,{x=a.x,y=a.y+1,z=a.z},0xFFFFFFFF,true,1)\nif id==31078 then AnyoneCore.Shotcall('Out',true,3,false)\nelseif id==31064 or id==31065 or id==31066 or id==31082 then AnyoneCore.Shotcall('Dodge',true,3,false) end\nself.used=true",
						conditions = 
						{
							
							{
								"ac9d7c90-2322-b02c-94b8-68ea1bd3f91c",
								true,
							},
							
							{
								"8e1075df-c2a8-f9b7-9b78-2ec82365479e",
								true,
							},
							
							{
								"343c63b2-3574-a737-9ad9-faf3b220adb9",
								true,
							},
						},
						name = "Cast shapes and countdowns",
						uuid = "844d0da5-4eb9-8168-a94e-787f89de4355",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Trash AoE casts",
						spellIDList = 
						{
							31063,
							31064,
							31065,
							31066,
							31067,
							31068,
							31069,
							31071,
							31072,
							31075,
							31076,
							31077,
							31078,
							31082,
							31087,
							31088,
							31089,
							31090,
							31091,
							31092,
							31093,
							31095,
							31096,
							31099,
							31100,
							31101,
							31102,
							31106,
						},
						uuid = "ac9d7c90-2322-b02c-94b8-68ea1bd3f91c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn maps",
						uuid = "8e1075df-c2a8-f9b7-9b78-2ec82365479e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or e.castinginfo.channelingid~=eventArgs.spellID or e.castinginfo.channeltime>=e.castinginfo.casttime then return false end\nfor _,a in ipairs(Argus.getCurrentAOEs()) do\n if a.entityID==eventArgs.entityID and a.aoeID==eventArgs.spellID then return true end\nend\nreturn false",
						name = "Actual AoE ready",
						uuid = "343c63b2-3574-a737-9ad9-faf3b220adb9",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Trash",
			eventType = 3,
			name = "[Draw/Timer] Trash - Cast AoEs",
			uuid = "888ccf7f-a9eb-9f24-8938-258d0a946b16",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 4000,
						alertPriority = 3,
						alertScale = 0.9,
						alertTTS = true,
						alertText = "HP to 1",
						conditions = 
						{
							
							{
								"5fe9148c-97cf-b8c9-bcc9-16b783939b1b",
								true,
							},
							
							{
								"780ec3cf-f3b7-03e8-89e8-5a28f0f47b14",
								true,
							},
						},
						uuid = "9f4c4588-c889-0891-a642-7c0991185f74",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn maps",
						uuid = "5fe9148c-97cf-b8c9-bcc9-16b783939b1b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Hells Nebula",
						spellIDList = 
						{
							31084,
							31108,
						},
						uuid = "780ec3cf-f3b7-03e8-89e8-5a28f0f47b14",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Trash",
			eventType = 3,
			name = "[Alert] Armor - Hell's Nebula",
			timeout = 1,
			uuid = "5c359768-dc7e-2561-801e-360b9b114138",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 4000,
						alertPriority = 3,
						alertScale = 0.9,
						alertTTS = true,
						alertText = "Tankbuster",
						conditions = 
						{
							
							{
								"610c0d30-fe18-cb2e-b9d7-aad37a117e9d",
								true,
							},
							
							{
								"b8df33f1-84c4-c151-bdb2-c54f4ba3c4a5",
								true,
							},
							
							{
								"5ef59fea-ff07-4502-9d9a-8994c6a9f043",
								true,
							},
						},
						uuid = "99403296-c433-5ff1-9294-b54a1fc684e9",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn maps",
						uuid = "610c0d30-fe18-cb2e-b9d7-aad37a117e9d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Deracinator",
						spellIDList = 
						{
							31074,
							31098,
						},
						uuid = "b8df33f1-84c4-c151-bdb2-c54f4ba3c4a5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						jobIDList = 
						{
							19,
							21,
							32,
							37,
							24,
							28,
							33,
							40,
						},
						name = "Tanks and healers",
						uuid = "5ef59fea-ff07-4502-9d9a-8994c6a9f043",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Trash",
			eventType = 3,
			name = "[Alert] Belladonna - Deracinator Tankbuster",
			timeout = 1,
			uuid = "15723902-40a8-3256-9009-9c14c0f9a87a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 4000,
						alertPriority = 3,
						alertScale = 0.9,
						alertTTS = true,
						alertText = "Spread around the mob",
						conditions = 
						{
							
							{
								"2183ac7b-b162-dc8d-ba0e-32e7625c0063",
								true,
							},
							
							{
								"91800143-330e-e622-b892-3e368eb4871d",
								true,
							},
							
							{
								"80dcddbf-8845-d82c-9141-7337379a0509",
								true,
							},
						},
						uuid = "63c29fb0-8f64-63bd-aa39-27c9ed76f60a",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn maps",
						uuid = "2183ac7b-b162-dc8d-ba0e-32e7625c0063",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Infernal Weight",
						spellIDList = 
						{
							31083,
							31107,
						},
						uuid = "91800143-330e-e622-b892-3e368eb4871d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or e.castinginfo.channelingid~=eventArgs.spellID then return false end\nlocal remaining=e.castinginfo.casttime-e.castinginfo.channeltime\nreturn remaining>0 and remaining<=1",
						name = "One second before resolution",
						uuid = "80dcddbf-8845-d82c-9141-7337379a0509",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Trash",
			eventType = 3,
			name = "[Call] Armor - Infernal Weight Spread",
			timeout = 6,
			uuid = "93ca6a49-9582-9ce7-8d80-8dfb10010de8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Alert",
						alertPriority = 3,
						alertScale = 0.9,
						alertTTS = true,
						alertText = "AoE and bleed",
						conditions = 
						{
							
							{
								"1c0a05fa-813c-8262-9a26-7305c370b1e3",
								true,
							},
							
							{
								"19e05646-16a4-98c0-87c9-fc00d669d6c7",
								true,
							},
						},
						uuid = "53b8ed64-6ace-14a8-89e3-8e2d4adbafcc",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn maps",
						uuid = "1c0a05fa-813c-8262-9a26-7305c370b1e3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Infernal Pain",
						spellIDList = 
						{
							31081,
							31105,
						},
						uuid = "19e05646-16a4-98c0-87c9-fc00d669d6c7",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Trash",
			eventType = 3,
			name = "[Alert] Dullahan - Infernal Pain AoE and Bleed",
			timeout = 1,
			uuid = "eb4a96ed-a2dc-d974-8131-b0b004a6a4ee",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "AnyoneCore.Shotcall('Mob DMG up buff',true,5,false)\nself.used=true",
						conditions = 
						{
							
							{
								"db1885ba-97cd-f3fc-985b-c32d5c7a6467",
								true,
							},
							
							{
								"1cf335c2-e937-042f-9450-e10789d007e9",
								true,
							},
							
							{
								"2c7872e5-5e00-6562-af04-c1c767bea3ad",
								true,
							},
						},
						name = "[Call] Sil'dihn Dullahan - King's Will",
						uuid = "65872aba-88df-c279-be9a-fc522317e89f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "db1885ba-97cd-f3fc-985b-c32d5c7a6467",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "King's Will cast",
						spellIDList = 
						{
							31080,
							31104,
						},
						uuid = "1cf335c2-e937-042f-9450-e10789d007e9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							19,
							21,
							32,
							37,
							24,
							28,
							33,
							40,
						},
						name = "Tanks and healers",
						uuid = "2c7872e5-5e00-6562-af04-c1c767bea3ad",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Trash",
			eventType = 3,
			name = "[Call] Sil'dihn Dullahan - King's Will",
			timeout = 2,
			uuid = "54ae16ec-6a40-48d1-ad5c-36a639320acc",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Sildihn criterion",
			name = "Silkie",
			uuid = "ef688073-7532-4f2c-99de-a993685a2c07",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "1044ddc5-51a3-69b6-94eb-89c17feae24f",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Silkie",
						uuid = "4446a1f0-6b97-090b-9506-ea499ce53018",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or not player.pos or not eventArgs then\n    self.used = true\n    return\nend\nlocal puff = TensorCore.mGetEntity(eventArgs.sourceEntityID)\nif not puff then\n    self.used = true\n    return\nend\nlocal _, _, puffKind = Argus.getEntityAuras(puff)\nif puffKind ~= 1512 then\n    self.used = true\n    return\nend\nlocal centerX = 0\nlocal centerZ = 0\nlocal centerCount = 0\nlocal puffList = TensorCore.getEntityGroupList(\"ContentID\", {contentid = 11370})\nfor _, candidate in pairs(puffList or {}) do\n    if candidate and candidate.pos and Argus.isEntityVisible(candidate) then\n        centerX = centerX + candidate.pos.x\n        centerZ = centerZ + candidate.pos.z\n        centerCount = centerCount + 1\n    end\nend\nif centerCount > 0 then\n    centerX = centerX / centerCount\n    centerZ = centerZ / centerCount\nelse\n    local bossList = TensorCore.getEntityGroupList(\"ContentID\", {contentid = 11369})\n    local boss = nil\n    for _, candidate in pairs(bossList or {}) do\n        if candidate and candidate.pos then boss = candidate break end\n    end\n    if not boss then self.used = true return end\n    centerX = boss.pos.x\n    centerZ = boss.pos.z\nend\nlocal target = {x = centerX, y = player.pos.y, z = centerZ}\nlocal distance = TensorCore.getDistance2d(player.pos, target)\nif not distance or distance < 0.25 then\n    self.used = true\n    return\nend\nlocal heading = TensorCore.getHeadingToTarget(player.pos, target)\nlocal tipLength = math.min(2.2, math.max(1.2, distance * 0.35))\nlocal baseLength = math.max(0.15, distance - tipLength)\nlocal drawer = TensorCore.getCachedDrawer(0xFF66FF66, 0xFF30B830, 0xFF188018, 0xFFFFFFFF, 3)\ndrawer:addTimedArrow(6500, player.pos.x, player.pos.y, player.pos.z, heading, baseLength, 1.0, tipLength, 2.4, 0, false, Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nself.used = true",
						conditions = 
						{
							
							{
								"be87a283-e664-5031-8f86-84b49891a62a",
								true,
							},
							
							{
								"5b25f2ac-2339-aa08-9a7d-4b04b8da9dcb",
								true,
							},
							
							{
								"98b41c79-a435-22c2-872e-b1f54cfc37f0",
								true,
							},
						},
						displayPath = "Sildihn criterion/Silkie",
						name = "Green tail donut arrow",
						uuid = "e5d32b9c-bb5d-6401-adf0-66a89ef67566",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "85e16155-41df-da96-825a-3bbd415b12a8",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Silkie",
						uuid = "4305c1a2-2727-5a65-a1d3-a64045059797",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Silkie",
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sil'dihn map",
						uuid = "be87a283-e664-5031-8f86-84b49891a62a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or not eventArgs or eventArgs.sourceEntityContentID ~= 11370 or eventArgs.newTetherID ~= 216 or eventArgs.newTargetID ~= player.id then\n    return false\nend\nlocal puff = TensorCore.mGetEntity(eventArgs.sourceEntityID)\nif not puff then\n    return false\nend\nlocal _, _, puffKind = Argus.getEntityAuras(puff)\nreturn puffKind == 1512",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Silkie",
						name = "[Draw] Silkie - Green Tail Donut Arrow tether",
						uuid = "5b25f2ac-2339-aa08-9a7d-4b04b8da9dcb",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=_G.JacobSilkieGuide\nreturn not s or s.phase~=4",
						dequeueIfLuaFalse = true,
						name = "Not Puff 4",
						uuid = "98b41c79-a435-22c2-872e-b1f54cfc37f0",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 15,
			name = "[Draw] Silkie - Green Tail Donut Arrow",
			uuid = "1996299c-b399-0b4d-b093-45fed8d57b60",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "778456c4-9c67-6317-bf90-0f56701f2869",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Silkie",
						uuid = "a8354e06-327f-3d7c-829a-77de6e4e7148",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertPriority = 3,
						alertScale = 0.89999997615814,
						alertTTS = true,
						alertText = "SPREAD — YELLOW TAIL",
						conditions = 
						{
							
							{
								"a12b1b57-d410-d379-8869-ac8ccae575d9",
								true,
							},
							
							{
								"35c5a2dd-1f63-c81c-81be-086ca1b6dd68",
								true,
							},
							
							{
								"c70e2b9d-6ad7-b14f-aba8-fb8604dd5fcf",
								true,
							},
						},
						displayPath = "Sildihn criterion/Silkie",
						name = "SPREAD — YELLOW TAIL",
						uuid = "4db2cff2-e1c5-eb71-b621-e9f0ca857803",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "927ee157-9f9d-1d62-a0ba-1e75866ffbfd",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Silkie",
						uuid = "eb0d3173-bb2b-dc5e-9434-09f9de33f4d2",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Silkie",
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sil'dihn map",
						uuid = "a12b1b57-d410-d379-8869-ac8ccae575d9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or not eventArgs or eventArgs.sourceEntityContentID ~= 11370 or eventArgs.newTetherID ~= 216 or eventArgs.newTargetID ~= player.id then\n    return false\nend\nlocal puff = TensorCore.mGetEntity(eventArgs.sourceEntityID)\nif not puff then\n    return false\nend\nlocal _, _, puffKind = Argus.getEntityAuras(puff)\nreturn puffKind == 1510",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Silkie",
						name = "[Alert] Silkie - Yellow Tail Spread tether",
						uuid = "35c5a2dd-1f63-c81c-81be-086ca1b6dd68",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=_G.JacobSilkieGuide\nreturn not s or s.phase~=4",
						dequeueIfLuaFalse = true,
						name = "Confirmed non-Puff4",
						uuid = "c70e2b9d-6ad7-b14f-aba8-fb8604dd5fcf",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			enabled = false,
			eventType = 15,
			name = "[Alert] Silkie - Yellow Tail Spread",
			uuid = "6a1057c9-7451-2692-a30f-4830663d3154",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "9ea596b9-9bf2-ce07-b853-416ffb4c2749",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Silkie",
						uuid = "53816816-fe4d-2412-818f-d670252c94ce",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertPriority = 3,
						alertScale = 0.89999997615814,
						alertTTS = true,
						alertText = "JUMP NOW — BLUE TAIL / FREEZE",
						conditions = 
						{
							
							{
								"af8b443b-a4a9-e20f-87fb-74096a423eae",
								true,
							},
							
							{
								"51ebaccb-a66b-e713-8581-1be4732dc95c",
								true,
							},
							
							{
								"665da272-7780-f650-8c87-2efe5febc8bd",
								true,
							},
						},
						displayPath = "Sildihn criterion/Silkie",
						name = "JUMP NOW — BLUE TAIL / FREEZE",
						uuid = "33bb5d01-f42b-d2d0-abbf-afa5e19929bf",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "2f693c49-26a3-419f-9228-7df0dc941e68",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Silkie",
						uuid = "9c18ae88-cfff-a65e-a3e1-d0b44d72ff16",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Silkie",
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sil'dihn map",
						uuid = "af8b443b-a4a9-e20f-87fb-74096a423eae",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or not eventArgs or eventArgs.sourceEntityContentID ~= 11370 or eventArgs.newTetherID ~= 216 or eventArgs.newTargetID ~= player.id then\n    return false\nend\nlocal puff = TensorCore.mGetEntity(eventArgs.sourceEntityID)\nif not puff then\n    return false\nend\nlocal _, _, puffKind = Argus.getEntityAuras(puff)\nreturn puffKind == 1511",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Silkie",
						name = "[Alert] Silkie - Blue Tail Freeze tether",
						uuid = "51ebaccb-a66b-e713-8581-1be4732dc95c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=_G.JacobSilkieGuide\nreturn not s or s.phase~=4",
						dequeueIfLuaFalse = true,
						name = "Confirmed non-Puff4",
						uuid = "665da272-7780-f650-8c87-2efe5febc8bd",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			enabled = false,
			eventType = 15,
			name = "[Alert] Silkie - Blue Tail Freeze",
			uuid = "d2399a80-164d-1880-9c51-2d6d73ff84c1",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "e85c7264-3a23-66f7-9695-69784a5b31ca",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Silkie",
						uuid = "498da478-6d38-a09a-ade5-1737bb5ff812",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if not _G.SildihnDrawPreferences or _G.SildihnDrawPreferences.puff2Version~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[Sildihn.Draws.lua]]\n local prior=_G.SildihnDrawPreferences\n local C=prior or {mode=1,puff2=0}\n if FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then\n   if not prior and (saved.mode==0 or saved.mode==1) then C.mode=saved.mode end\n   if C.puff2==nil and (saved.puff2==0 or saved.puff2==1) then C.puff2=saved.puff2 end\n   if not prior and (saved.puff2==0 or saved.puff2==1) then C.puff2=saved.puff2 end\n  end\n end\n if C.puff2~=0 and C.puff2~=1 then C.puff2=0 end\n if _G.JacobSilkieGuide and (_G.JacobSilkieGuide.mode==0 or _G.JacobSilkieGuide.mode==1) then C.mode=_G.JacobSilkieGuide.mode end\n function C.save()\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(path,{mode=C.mode,puff2=C.puff2})\n end\n C.puff2Version=1\n _G.SildihnDrawPreferences=C;C.save()\nend\nlocal player = TensorCore.mGetPlayer()\nif not player or not player.pos or not eventArgs then\n    self.used = true\n    return\nend\n\nlocal puff = TensorCore.mGetEntity(eventArgs.sourceEntityID)\nif not puff or not puff.pos then\n    self.used = true\n    return\nend\n\nlocal bossList = TensorCore.getEntityGroupList(\"ContentID\", {contentid = 11369})\nlocal boss = nil\nfor _, candidate in pairs(bossList or {}) do\n    if candidate and candidate.pos then\n        boss = candidate\n        break\n    end\nend\nif not boss then\n    self.used = true\n    return\nend\n\nlocal _, bossTail = Argus.getEntityAuras(boss)\nif bossTail ~= 1501 and bossTail ~= 1502 then\n    self.used = true\n    return\nend\n\nlocal _, _, puffKind = Argus.getEntityAuras(puff)\n\nlocal centerX = 0\nlocal centerZ = 0\nlocal centerCount = 0\nlocal puffList = TensorCore.getEntityGroupList(\"ContentID\", {contentid = 11370})\nfor _, candidate in pairs(puffList or {}) do\n    if candidate and candidate.pos and Argus.isEntityVisible(candidate) then\n        local _, _, candidateKind = Argus.getEntityAuras(candidate)\n        if candidateKind == 1510 or candidateKind == 1511 then\n            centerX = centerX + candidate.pos.x\n            centerZ = centerZ + candidate.pos.z\n            centerCount = centerCount + 1\n        end\n    end\nend\n\nif centerCount > 0 then\n    centerX = centerX / centerCount\n    centerZ = centerZ / centerCount\nelse\n    centerX = boss.pos.x\n    centerZ = boss.pos.z\nend\n\nlocal dx = puff.pos.x - centerX\nlocal dz = puff.pos.z - centerZ\nlocal radialDistance = math.sqrt(dx * dx + dz * dz)\nif radialDistance < 0.5 then\n    self.used = true\n    return\nend\n\nlocal edgeRadius = 18.0\nlocal targetX\nlocal targetZ\n\nlocal function projectToSquareEdge(x, z)\n    local dominant = math.max(math.abs(x), math.abs(z))\n    if dominant < 0.5 then\n        return nil, nil\n    end\n    local scale = edgeRadius / dominant\n    return centerX + x * scale, centerZ + z * scale\nend\n\nif bossTail == 1501 then\n    -- Blue tail: both puff colours are sent straight out to the nearest square edge.\n    targetX, targetZ = projectToSquareEdge(dx, dz)\nelseif puffKind == 1511 then\n    -- Green tail, blue puff: use a cardinal edge.\n    if math.abs(dx) >= math.abs(dz) then\n        targetX = centerX + (dx >= 0 and edgeRadius or -edgeRadius)\n        targetZ = centerZ\n    else\n        targetX = centerX\n        targetZ = centerZ + (dz >= 0 and edgeRadius or -edgeRadius)\n    end\nelseif puffKind == 1510 then\n    -- Green tail, yellow puff: use the closest square edge in its current direction.\n    targetX, targetZ = projectToSquareEdge(dx, dz)\nelse\n    self.used = true\n    return\nend\n\n-- PF is restricted to the four mixed-colour Puff 2 tethers.\nlocal prefs=_G.SildihnDrawPreferences\nlocal pf=prefs.puff2==1 and centerCount==4\nlocal diagonal=math.abs(dx)>3 and math.abs(dz)>3\nif pf and not diagonal and bossTail==1501 and puffKind==1510 then\n    -- Clockwise around arena: north->east; south->west.\n    targetX,targetZ=projectToSquareEdge(-dz,dx)\nelseif pf and not diagonal and bossTail==1502 and puffKind==1511 then\n    -- Both east/west blue puffs point north; retain their own column.\n    targetX,targetZ=puff.pos.x,centerZ-edgeRadius\nelseif pf and diagonal and bossTail==1502 and puffKind==1511 then\n    -- Either adjacent edge works. Pick the closest to the tethered player.\n    local sx=dx>=0 and 1 or -1\n    local sz=dz>=0 and 1 or -1\n    local ax,az=centerX+sx*edgeRadius,puff.pos.z\n    local bx,bz=puff.pos.x,centerZ+sz*edgeRadius\n    if (player.pos.x-ax)^2+(player.pos.z-az)^2 <= (player.pos.x-bx)^2+(player.pos.z-bz)^2 then\n        targetX,targetZ=ax,az\n    else targetX,targetZ=bx,bz end\nend\n\nif not targetX or not targetZ then\n    self.used = true\n    return\nend\n\nlocal source = player.pos\nlocal target = {x = targetX, y = source.y, z = targetZ}\nif pf then\n TensorCore.getStaticDrawer(0x5066FF66,2):addTimedCircle(6500,target.x,target.y+.05,target.z,.7,0,false,true,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nend\nlocal distance = TensorCore.getDistance2d(source, target)\nif distance > 0.25 then\n    local heading = TensorCore.getHeadingToTarget(source, target)\n    local tipLength = math.min(2.4, distance * 0.35)\n    local baseLength = math.max(0.1, distance - tipLength)\n    local drawer = TensorCore.getCachedDrawer(\n        pf and 0xFF66FF66 or 0xFF66CCFF, pf and 0xFF30B830 or 0xFF2080FF, pf and 0xFF188018 or 0xFF1060AA, 0xFFFFFFFF, 3\n    )\n    drawer:addTimedArrow(\n        6500,\n        source.x, source.y, source.z,\n        heading,\n        baseLength, 1.1, tipLength, 2.6,\n        0, false, Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n    )\nend\n\nself.used = true",
						conditions = 
						{
							
							{
								"742fddef-9dc3-4cae-8f23-01a4522b3e2d",
								true,
							},
							
							{
								"33195c54-fa29-cee0-b7c6-810e8e371873",
								true,
							},
							
							{
								"8fee7c81-5855-7459-88d0-11c7b23e2f53",
								true,
							},
						},
						displayPath = "Sildihn criterion/Silkie",
						name = "Silkie Fresh Puff - move tethered puff",
						uuid = "93a89c94-57ba-248e-94b4-07b439cea969",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "b8bbb862-dd83-47b7-af28-0f94d61cd485",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Silkie",
						uuid = "cb28b821-723d-ea74-ad21-5947f92d4684",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or not eventArgs or eventArgs.sourceEntityContentID ~= 11370 or eventArgs.newTetherID ~= 216 or eventArgs.newTargetID ~= player.id then\n    return false\nend\nlocal puff = TensorCore.mGetEntity(eventArgs.sourceEntityID)\nif not puff then\n    return false\nend\nlocal _, _, puffKind = Argus.getEntityAuras(puff)\nreturn puffKind ~= 1512",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Silkie",
						name = "Silken Puff tether to me",
						uuid = "33195c54-fa29-cee0-b7c6-810e8e371873",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=_G.JacobSilkieGuide\nreturn not s or s.phase~=4",
						dequeueIfLuaFalse = true,
						name = "Not Puff 4",
						uuid = "8fee7c81-5855-7459-88d0-11c7b23e2f53",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "742fddef-9dc3-4cae-8f23-01a4522b3e2d",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 15,
			name = "[Draw] Silkie Fresh Puff - Tail Guidance",
			uuid = "ae09427b-352b-cf8e-9952-fbc742d80366",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "617fb52b-10e6-33d1-957a-eb45920cccd4",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Silkie",
						uuid = "85d8aa46-77fa-e6b2-9c88-94380d8eeab8",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertPriority = 3,
						alertScale = 0.89999997615814,
						alertTTS = true,
						alertText = "MOVE IN — GREEN TAIL / DONUT",
						conditions = 
						{
							
							{
								"7d0c26fb-d642-f6d4-807f-159ecbdf7e97",
								true,
							},
							
							{
								"17426275-395e-3eb3-889e-6f7ee7771336",
								true,
							},
							
							{
								"1781fd4e-b264-3bd5-8f83-0f05f16b6e88",
								true,
							},
						},
						displayPath = "Sildihn criterion/Silkie",
						name = "MOVE IN — GREEN TAIL / DONUT",
						uuid = "c5de5b3f-0565-cfa3-afe8-8f7e2145fd71",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "371763bc-f074-0409-96ab-4adafc859d91",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Silkie",
						uuid = "2cb57c3c-c099-042c-98c2-11d8c7821611",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Silkie",
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sil'dihn map",
						uuid = "7d0c26fb-d642-f6d4-807f-159ecbdf7e97",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or not eventArgs or eventArgs.sourceEntityContentID ~= 11370 or eventArgs.newTetherID ~= 216 or eventArgs.newTargetID ~= player.id then\n    return false\nend\nlocal puff = TensorCore.mGetEntity(eventArgs.sourceEntityID)\nif not puff then\n    return false\nend\nlocal _, _, puffKind = Argus.getEntityAuras(puff)\nreturn puffKind == 1512",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Silkie",
						name = "[Alert] Silkie - Green Tail Donut tether",
						uuid = "17426275-395e-3eb3-889e-6f7ee7771336",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=_G.JacobSilkieGuide\nreturn not s or s.phase~=4",
						dequeueIfLuaFalse = true,
						name = "Not Puff 4",
						uuid = "1781fd4e-b264-3bd5-8f83-0f05f16b6e88",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 15,
			name = "[Alert] Silkie - Green Tail Donut",
			uuid = "1de8f8a5-a167-acda-a87b-5d59508d58b4",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Sildihn criterion/Silkie",
			name = "Fresh Puff 1",
			uuid = "bd3fd57f-9a16-027e-9460-2a29cc8e7716",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "77141728-7197-f308-a23f-864eccf63a2a",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Silkie",
						uuid = "a3b0a78f-d4b7-ee28-b9a8-491c471ae30d",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Silkie",
						name = "Fresh Puff 1",
						uuid = "f5f3b5b0-05de-6d02-b6e5-5847038a36ff",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local puffs = (_G.JacobSilkieGuide and _G.JacobSilkieGuide.entities(11370) or {})\nlocal flags = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\nfor _, puff in pairs(puffs or {}) do\n    if puff and puff.pos and (Argus.getEntityModel(puff)==14835 or Argus.getEntityModel(puff)==14838) and Argus.isEntityVisible(puff) then\n        local _, _, kind = Argus.getEntityAuras(puff)\n        local drawer\n        if kind == 1510 then\n            drawer = TensorCore.getCachedDrawer(0xFF00FFFF, 0xFF00FFFF, 0xFF0099CC, 0xFFFFFFFF, 2.0, 0, flags)\n        elseif kind == 1511 then\n            drawer = TensorCore.getCachedDrawer(0xFFFF7F4D, 0xFFFF7F4D, 0xFFCC4020, 0xFFFFFFFF, 2.0, 0, flags)\n        elseif kind == 1512 then\n            drawer = TensorCore.getCachedDrawer(0xFF33DD66, 0xFF33DD66, 0xFF168A3A, 0xFFFFFFFF, 2.0, 0, flags)\n        end\n        if drawer then\n            drawer:addTimedCircle(12000, puff.pos.x, puff.pos.y, puff.pos.z, 2.8, 0, false, true, flags)\n        end\n    end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"cce4a104-e9b3-4008-9bda-c340823008a6",
								true,
							},
							
							{
								"27e03684-4be4-e52c-8e20-354bd68998bb",
								true,
							},
						},
						displayPath = "Sildihn criterion/Silkie/Fresh Puff 1",
						name = "Draw Fresh Puff 1 pom colours",
						uuid = "5bb31241-8132-fd51-9b84-b56ad3a732a5",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "f23ec77b-4d98-0f27-9f57-7e0251f9b05b",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Silkie",
						uuid = "64caec2a-275c-9a05-b62c-66e83c8f9e1f",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Silkie",
						name = "Fresh Puff 1",
						uuid = "c720567e-68c6-138a-8ff5-3e5b612a6c24",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local event = eventArgs\nif not event or event.entityContentID ~= 11370 then\n    return false\nend\nlocal changed = event.newActiveAura2\nif changed ~= 1510 and changed ~= 1511 and changed ~= 1512 then\n    return false\nend\nlocal count = 0\nlocal puffs = (_G.JacobSilkieGuide and _G.JacobSilkieGuide.entities(11370) or {})\nfor _, puff in pairs(puffs or {}) do\n    if puff and puff.pos and (Argus.getEntityModel(puff)==14835 or Argus.getEntityModel(puff)==14838) and Argus.isEntityVisible(puff) then\n        local _, _, kind = Argus.getEntityAuras(puff)\n        if kind == 1510 or kind == 1511 or kind == 1512 then\n            count = count + 1\n        end\n    end\nend\nreturn count == 3",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Silkie/Fresh Puff 1",
						name = "Fresh Puff 1 has three visible poms",
						uuid = "27e03684-4be4-e52c-8e20-354bd68998bb",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "cce4a104-e9b3-4008-9bda-c340823008a6",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie/Fresh Puff 1",
			eventType = 25,
			name = "[Draw] Silkie Fresh Puff 1 - Pom Colours",
			uuid = "ecec2d41-c1e9-f59e-92d2-0225edd43536",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "b3894bd4-de55-93c9-b722-4003ba567cc7",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Silkie",
						uuid = "a14adbbd-fdc9-7cac-9b75-a8d2657109b9",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Silkie",
						name = "Fresh Puff 1",
						uuid = "ee18399e-929f-9ef6-8b67-dc4232d89029",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=_G.JacobSilkieGuide\nlocal boss=TensorCore.mGetEntity(eventArgs.entityID)\nif s and boss then\n local point={x=boss.pos.x-math.sin(boss.pos.h)*3.5,y=boss.pos.y,z=boss.pos.z-math.cos(boss.pos.h)*3.5}\n s.guide(point,5000,'Stack behind boss',s.hazards(false))\n AnyoneCore.Shotcall('Stack behind boss',true,4,false)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"08a15002-97b2-41ef-8422-8a2d4142ece6",
								true,
							},
							
							{
								"32704b00-2603-fe60-a662-9e9f26055051",
								true,
							},
						},
						displayPath = "Sildihn criterion/Silkie/Fresh Puff 1",
						name = "Arrow to Silkie for Fresh Puff 1 stack",
						uuid = "9930bbca-9ab5-8e8d-8ca1-ce06fe001b73",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "b16e4fb1-2a0c-1b1a-bda4-0df22e28b2ba",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Silkie",
						uuid = "3be42a63-51a5-3293-bd45-4f607f494bb0",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Silkie",
						name = "Fresh Puff 1",
						uuid = "261f36ad-627a-9055-b931-8a42d471d217",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local event = eventArgs\nif not event or event.entityContentID ~= 11369 or (event.spellID~=30551 and event.spellID~=30586) then\n    return false\nend\nlocal count = 0\nlocal puffs = (_G.JacobSilkieGuide and _G.JacobSilkieGuide.entities(11370) or {})\nfor _, puff in pairs(puffs or {}) do\n    if puff and puff.pos and (Argus.getEntityModel(puff)==14835 or Argus.getEntityModel(puff)==14838) and Argus.isEntityVisible(puff) then\n        local _, _, kind = Argus.getEntityAuras(puff)\n        if kind == 1510 or kind == 1511 or kind == 1512 then\n            count = count + 1\n        end\n    end\nend\nreturn count == 3",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Silkie/Fresh Puff 1",
						name = "Fresh Puff 1 Bracing Suds",
						uuid = "32704b00-2603-fe60-a662-9e9f26055051",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "08a15002-97b2-41ef-8422-8a2d4142ece6",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie/Fresh Puff 1",
			eventType = 3,
			name = "[Draw] Silkie Fresh Puff 1 - Stack Behind Boss",
			uuid = "2e0d60e3-0c40-80e2-aaa5-afc9e515f745",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "83f39a3b-ce11-4c5e-b222-98abeeb2226b",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Silkie",
						uuid = "7f388d33-6f1d-2d46-b382-1e55abc92884",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Silkie",
						name = "Fresh Puff 1",
						uuid = "9781bc84-9014-ce6d-98b4-dc3e21c643f5",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=_G.JacobSilkieGuide\nlocal player=TensorCore.mGetPlayer()\nif not s or not s.boss or not player then self.used=true;return end\nlocal green=s.plan1()\nif not green then s.clear();self.used=true;return end\nlocal dx,dz=green.pos.x-s.boss.pos.x,green.pos.z-s.boss.pos.z\nlocal distance=math.sqrt(dx*dx+dz*dz)\nif distance<1 then self.used=true;return end\nlocal offset=eventArgs.targetID==player.id and 2.5 or -2.5\nlocal target={x=green.pos.x+dx/distance*offset,y=green.pos.y,z=green.pos.z+dz/distance*offset}\ns.guide(target,8500,eventArgs.targetID==player.id and 'Behind green puff' or 'Line stack',{},true)\nself.used=true",
						conditions = 
						{
							
							{
								"9722f832-1ee5-448b-82b4-950f80b50188",
								true,
							},
							
							{
								"0eb8e1c1-9755-216e-a799-037630da66c9",
								true,
							},
						},
						displayPath = "Sildihn criterion/Silkie/Fresh Puff 1",
						name = "Arrow to remaining non-green pom",
						uuid = "ae0858b1-0ec2-f7c0-a900-6150320b8d2a",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "3d8c2c36-ce1f-099d-8efa-dd7429aeb5f1",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Silkie",
						uuid = "afefd896-2762-7d52-a6ea-984af5daf785",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Silkie",
						name = "Fresh Puff 1",
						uuid = "b98c93ba-e343-3f86-8398-643582f638b3",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local event = eventArgs\nif not event or event.entityContentID ~= 11369 or event.spellID ~= 31227 then\n    return false\nend\nlocal count = 0\nlocal puffs = (_G.JacobSilkieGuide and _G.JacobSilkieGuide.entities(11370) or {})\nfor _, puff in pairs(puffs or {}) do\n    if puff and puff.pos and (Argus.getEntityModel(puff)==14835 or Argus.getEntityModel(puff)==14838) and Argus.isEntityVisible(puff) then\n        local _, _, kind = Argus.getEntityAuras(puff)\n        if kind == 1510 or kind == 1511 or kind == 1512 then\n            count = count + 1\n        end\n    end\nend\nreturn count == 3",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Silkie/Fresh Puff 1",
						name = "Fresh Puff 1 Slippery Soap",
						uuid = "0eb8e1c1-9755-216e-a799-037630da66c9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "9722f832-1ee5-448b-82b4-950f80b50188",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie/Fresh Puff 1",
			eventType = 2,
			name = "[Draw] Silkie Fresh Puff 1 - Line Stack",
			uuid = "70c5538b-77f3-681d-a395-ff55fc2405bc",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=_G.JacobSilkieGuide\nlocal boss=TensorCore.mGetEntity(eventArgs.entityID)\nlocal player=TensorCore.mGetPlayer()\nif s and boss and player and (Argus.getEntityModel(boss)==14834 or Argus.getEntityModel(boss)==14837) then\n local _,tail=Argus.getEntityAuras(boss)\n if tail==1500 then\n  local job=player.job\n  local north=job==19 or job==21 or job==32 or job==37\n  local direction=north and -1 or 1\n  local hazards=s.hazards(true)\n  hazards[#hazards+1]={kind='yellow',x=boss.pos.x,z=boss.pos.z,h=boss.pos.h}\n  local candidates={}\n  for _,radius in ipairs({10,9,8,11,12}) do\n   candidates[#candidates+1]={x=boss.pos.x,y=boss.pos.y,z=boss.pos.z+direction*radius}\n  end\n  s.guide(s.pick(candidates,hazards,candidates[1]),5000,north and 'North' or 'South',hazards)\n  AnyoneCore.Shotcall('Cardinals',true,4,false)\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"1ed193b4-7745-eb90-8dd1-e691e6da483c",
								true,
							},
							
							{
								"6262494c-26be-b9b3-ad5a-f5d8e02540e5",
								true,
							},
						},
						name = "Cardinal guidance",
						uuid = "dc9c92d1-9786-3fda-967b-dad67f70f32b",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						uuid = "1ed193b4-7745-eb90-8dd1-e691e6da483c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							30554,
							30589,
						},
						uuid = "6262494c-26be-b9b3-ad5a-f5d8e02540e5",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 3,
			execute = "if eventArgs.entityContentID~=11369 or eventArgs.spellID~=30554 then self.used=true;return end\nlocal player=TensorCore.mGetPlayer()\nlocal boss=TensorCore.mGetEntity(eventArgs.entityID)\nif not player or not boss or (player.localmapid~=1075 and player.localmapid~=1076) then self.used=true;return end\nlocal _,tail=Argus.getEntityAuras(boss)\nif tail~=1500 then self.used=true;return end\nlocal job=player.job\nlocal x,z,label=0,0,nil\nif job==19 or job==21 or job==32 or job==37 then z=-10;label=\"N\"\nelseif job==24 or job==28 or job==33 or job==40 then z=10;label=\"S\"\nelseif job==20 or job==22 or job==30 or job==34 or job==39 or job==41 then x=-10;label=\"W\"\nelse x=10;label=\"E\" end\nlocal target={x=boss.pos.x+x,y=boss.pos.y,z=boss.pos.z+z}\nlocal drawer=TensorCore.getStaticDrawer(0xFF66FF99,2)\ndrawer:addTimedCircle(6000,target.x,target.y+.05,target.z,1,0,false,true)\nlocal distance=TensorCore.getDistance2d(player.pos,target)\nif distance>1 then drawer:addTimedArrow(6000,player.pos.x,player.pos.y+.05,player.pos.z,TensorCore.getHeadingToTarget(player.pos,target),math.max(.1,distance-1),1,1,1.5,0,false) end\nAnyoneCore.addTimedWorldText(6000,\"SPREAD \"..label,{x=target.x,y=target.y+1.5,z=target.z},0xFFFFFFFF,true,1.4)\nAnyoneCore.Shotcall(\"Spread\",true,4,false)\nself.used=true",
			name = "[Draw] Silkie - Cardinal Spread Positions",
			timeout = 1,
			uuid = "6014f906-2765-aaff-98e5-66955a449311",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player=TensorCore.mGetPlayer()\nlocal boss=TensorCore.mGetEntity(eventArgs.entityID)\nif not player or not boss then self.used=true;return end\nif (eventArgs.spellID==30560 or eventArgs.spellID==30595) then\n \n\n local drawer=TensorCore.getStaticDrawer(0x404D7FFF,2)\n drawer:addTimedCrossOnEnt(3600,boss.id,120,10,nil,0,false,true,0,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nelseif (eventArgs.spellID==30561 or eventArgs.spellID==30596) then\n AnyoneCore.Shotcall(\"In\",true,4,false)\n TensorCore.getStaticDrawer(0x403333FF,2):addTimedDonut(3600,boss.pos.x,boss.pos.y+.05,boss.pos.z,5,60,0,false,true)\nelseif (eventArgs.spellID==30562 or eventArgs.spellID==30597) then\n \n local drawer=TensorCore.getStaticDrawer(0x603333FF,2)\n for i=0,3 do drawer:addTimedConeOnEnt(3600,boss.id,60,math.pi/4,nil,0,false,true,math.pi/4+i*math.pi/2,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"5547cbb3-6e9f-24a3-b23a-1b4d89fc6606",
								true,
							},
							
							{
								"4c6e09f6-6f86-c185-bc7e-91028121d669",
								true,
							},
						},
						name = "Soap resolution",
						uuid = "5aff35f9-836f-7b7c-8ca4-e85c889f2006",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 3500,
						alertPriority = 3,
						alertTTS = true,
						alertText = "Keep moving, dodge cross",
						conditions = 
						{
							
							{
								"5547cbb3-6e9f-24a3-b23a-1b4d89fc6606",
								true,
							},
							
							{
								"c69c70f5-47fa-b9b6-9112-8712f78b1242",
								true,
							},
						},
						name = "Keep moving, dodge cross",
						uuid = "25bc1e8f-dbd8-d639-a7de-3ed49fb3fc3e",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 3500,
						alertPriority = 3,
						alertTTS = true,
						alertText = "Spread",
						conditions = 
						{
							
							{
								"5547cbb3-6e9f-24a3-b23a-1b4d89fc6606",
								true,
							},
							
							{
								"67fc12da-93b3-8c3d-9fa8-941d16793e0b",
								true,
							},
						},
						name = "Spread",
						uuid = "b0076c35-4d3c-80df-b6e4-955f0ee77ae7",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						uuid = "5547cbb3-6e9f-24a3-b23a-1b4d89fc6606",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							30560,
							30561,
							30562,
							30595,
							30596,
							30597,
						},
						uuid = "4c6e09f6-6f86-c185-bc7e-91028121d669",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30560,
						spellIDList = 
						{
							30560,
							30595,
						},
						uuid = "c69c70f5-47fa-b9b6-9112-8712f78b1242",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30562,
						spellIDList = 
						{
							30562,
							30597,
						},
						uuid = "67fc12da-93b3-8c3d-9fa8-941d16793e0b",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 2,
			execute = "if eventArgs.entityContentID~=11369 or eventArgs.spellID~=30558 then self.used=true;return end\nlocal player=TensorCore.mGetPlayer()\nlocal boss=TensorCore.mGetEntity(eventArgs.entityID)\nif not player or not boss or (player.localmapid~=1075 and player.localmapid~=1076) then self.used=true;return end\nlocal _,tail=Argus.getEntityAuras(boss)\nif tail==1500 then\nlocal job=player.job\nlocal x,z,label=0,0,nil\nif job==19 or job==21 or job==32 or job==37 then z=-10;label=\"N\"\nelseif job==24 or job==28 or job==33 or job==40 then z=10;label=\"S\"\nelseif job==20 or job==22 or job==30 or job==34 or job==39 or job==41 then x=-10;label=\"W\"\nelse x=10;label=\"E\" end\nlocal target={x=boss.pos.x+x,y=boss.pos.y,z=boss.pos.z+z}\nlocal drawer=TensorCore.getStaticDrawer(0xFF66FF99,2)\ndrawer:addTimedCircle(6000,target.x,target.y+.05,target.z,1,0,false,true)\nlocal distance=TensorCore.getDistance2d(player.pos,target)\nif distance>1 then drawer:addTimedArrow(6000,player.pos.x,player.pos.y+.05,player.pos.z,TensorCore.getHeadingToTarget(player.pos,target),math.max(.1,distance-1),1,1,1.5,0,false) end\nAnyoneCore.addTimedWorldText(6000,\"SPREAD \"..label,{x=target.x,y=target.y+1.5,z=target.z},0xFFFFFFFF,true,1.4)\nAnyoneCore.Shotcall(\"Spread\",true,4,false)\nself.used=true\nelseif tail==1501 then\n local count=0\n local puffs=TensorCore.getEntityGroupList(\"ContentID\",{contentid=11370})\n for _,puff in pairs(puffs) do if Argus.isEntityVisible(puff) then count=count+1 end end\n if count==3 then AnyoneCore.Shotcall(\"Keep moving\",true,4,false) end\n self.used=true\nelse self.used=true end",
			name = "[Draw/Call] Silkie - Slippery Soap Resolution",
			timeout = 1,
			uuid = "a513a806-4834-00d7-84a7-e99964c70e3f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						actionID = 7559,
						conditions = 
						{
							
							{
								"e19d9ffb-49e1-3595-9860-506d823ce0f1",
								true,
							},
							
							{
								"cdc98b77-7493-baf9-930e-0136ce82866a",
								true,
							},
							
							{
								"792a1579-6afc-1630-8da9-3687e9fa4236",
								true,
							},
							
							{
								"bc7d8ddb-baec-2be2-9600-5b7d756a4984",
								true,
							},
						},
						uuid = "8b5d49f9-46a2-02e3-ad4f-45dbe9455c13",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						uuid = "e19d9ffb-49e1-3595-9860-506d823ce0f1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							30572,
							30607,
						},
						uuid = "cdc98b77-7493-baf9-930e-0136ce82866a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						jobIDList = 
						{
							24,
							28,
							33,
							40,
							25,
							27,
							35,
							42,
						},
						uuid = "792a1579-6afc-1630-8da9-3687e9fa4236",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7559,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						uuid = "bc7d8ddb-baec-2be2-9600-5b7d756a4984",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 3,
			name = "[Mit/Utility] Silkie Dust Bluster - Surecast",
			uuid = "3ea130dd-c2d8-0fc0-b3a3-a3b4230051ea",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 4700,
						alertPriority = 3,
						alertTTS = true,
						alertText = "In",
						conditions = 
						{
							
							{
								"9b1f04cd-8d74-4397-8a64-b230d448f353",
								true,
							},
							
							{
								"84a743ea-eae8-ab3b-885f-aaec5aed2727",
								true,
							},
							
							{
								"d5c53b24-091e-698e-b2fe-4cc9ca4f805b",
								true,
							},
							
							{
								"833a6f17-1e5f-dc56-8f09-5093be92d08c",
								true,
							},
						},
						uuid = "0a07b1fe-73b6-f2c6-ad1b-9688f03c07fb",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						uuid = "84a743ea-eae8-ab3b-885f-aaec5aed2727",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							30567,
							30602,
						},
						uuid = "d5c53b24-091e-698e-b2fe-4cc9ca4f805b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local boss=TensorCore.mGetEntity(eventArgs.entityID)\nif not boss or (Argus.getEntityModel(boss)~=14834 and Argus.getEntityModel(boss)~=14837) then return false end\nlocal _,tail=Argus.getEntityAuras(boss)\nreturn tail==1502",
						dequeueIfLuaFalse = true,
						name = "Green boss tail",
						uuid = "833a6f17-1e5f-dc56-8f09-5093be92d08c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "9b1f04cd-8d74-4397-8a64-b230d448f353",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 3,
			name = "[Call] Silkie - Soaping Spree Donut",
			timeout = 1,
			uuid = "e700a872-3863-9655-b0d8-d5fa4ff47a9b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local caster=TensorCore.mGetEntity(eventArgs.entityID)\nif not caster or not caster.pos then self.used=true;return end\nlocal duration=math.max(1,(eventArgs.channelTimeMax+(((eventArgs.spellID==30557 or eventArgs.spellID==30592) or eventArgs.spellID==30592) and .3 or 0))*1000)\nlocal drawer=TensorCore.getStaticDrawer(0x403333FF,2)\nif (eventArgs.spellID==30568 or eventArgs.spellID==30603) then\n drawer:addTimedCross(duration,caster.pos.x,caster.pos.y+.05,caster.pos.z,120,10,caster.pos.h,0,false,true)\nelseif (eventArgs.spellID==30569 or eventArgs.spellID==30604) then\n drawer:addTimedDonut(duration,caster.pos.x,caster.pos.y+.05,caster.pos.z,5,60,0,false,true)\nelse\n drawer:addTimedCone(duration,caster.pos.x,caster.pos.y+.05,caster.pos.z,60,math.pi/4,caster.pos.h,0,false,true)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"aef2f8ce-118a-4e69-b441-999554bf9f7f",
								true,
							},
							
							{
								"86d3ebc1-edd8-4c17-9ef2-14d3f11ebd47",
								true,
							},
							
							{
								"14cc418a-7461-bd76-baae-422d212fff74",
								true,
							},
						},
						name = "Puff hazard shapes",
						uuid = "5810609b-5849-c352-be0b-4640e7b0fb47",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							30557,
							30592,
							30568,
							30569,
							30570,
							30603,
							30604,
							30605,
						},
						uuid = "86d3ebc1-edd8-4c17-9ef2-14d3f11ebd47",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.entityContentID==11369 or eventArgs.entityContentID==11370",
						dequeueIfLuaFalse = true,
						name = "Silkie or puff helper",
						uuid = "14cc418a-7461-bd76-baae-422d212fff74",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "aef2f8ce-118a-4e69-b441-999554bf9f7f",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 3,
			name = "[Draw] Silkie - Puff Detonation AoEs",
			timeout = 1,
			uuid = "718e8880-4940-f969-a5ad-e75a75f9d8b8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
			},
			conditions = 
			{
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 13,
			execute = "if not _G.SildihnDrawPreferences or _G.SildihnDrawPreferences.puff2Version~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[Sildihn.Draws.lua]]\n local prior=_G.SildihnDrawPreferences\n local C=prior or {mode=1,puff2=0}\n if FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then\n   if not prior and (saved.mode==0 or saved.mode==1) then C.mode=saved.mode end\n   if C.puff2==nil and (saved.puff2==0 or saved.puff2==1) then C.puff2=saved.puff2 end\n   if not prior and (saved.puff2==0 or saved.puff2==1) then C.puff2=saved.puff2 end\n  end\n end\n if C.puff2~=0 and C.puff2~=1 then C.puff2=0 end\n if _G.JacobSilkieGuide and (_G.JacobSilkieGuide.mode==0 or _G.JacobSilkieGuide.mode==1) then C.mode=_G.JacobSilkieGuide.mode end\n function C.save()\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(path,{mode=C.mode,puff2=C.puff2})\n end\n C.puff2Version=1\n _G.SildihnDrawPreferences=C;C.save()\nend\nlocal gatePlayer=TensorCore.mGetPlayer()\nif not gatePlayer or (gatePlayer.localmapid~=1075 and gatePlayer.localmapid~=1076) then return end\nlocal prior=_G.JacobSilkieGuide\nlocal now=GUI:GetTime()\nif prior and prior.lastPulse and now-prior.lastPulse<.25 then return end\n-- Owned helper state; no party-roster access or plugin settings are modified.\nlocal s=_G.JacobSilkieGuide\nif not s or s.version~=8 then\n s=s or {mode=_G.SildihnDrawPreferences.mode,phase=0,dead=false,draws={},tethers={}}\n s.version=8\n _G.JacobSilkieGuide=s\n s.registry=s.registry or {[11369]={},[11370]={},[11371]={}}\n s.raw=s.raw or {[11369]={},[11370]={},[11371]={}}\n function s.entities(cid)\n  local out,seen={},{}\n  for id in pairs(s.registry[cid] or {}) do\n   local e=TensorCore.mGetEntity(id)\n   if e then out[#out+1]=e;seen[id]=true end\n  end\n  for id in pairs(s.raw[cid] or {}) do\n   if not seen[id] then local e=TensorCore.mGetEntity(id);if e then out[#out+1]=e end end\n  end\n  return out\n end\n function s.plan1()\n  local green,remaining={},nil\n  local visible=0\n  for _,e in ipairs(s.entities(11370)) do\n   if (Argus.getEntityModel(e)==14835 or Argus.getEntityModel(e)==14838) and Argus.isEntityVisible(e) then\n    visible=visible+1\n    local _,_,kind=Argus.getEntityAuras(e)\n    if kind==1512 then green[#green+1]=e elseif kind==1510 or kind==1511 then remaining={entity=e,kind=kind} end\n   end\n  end\n  if visible~=3 or #green~=2 or not remaining then return nil end\n  local e=remaining.entity\n  local hazard={kind=remaining.kind==1510 and 'yellow' or 'cross',x=e.pos.x,z=e.pos.z,h=e.pos.h}\n  local threatened,other\n  for _,g in ipairs(green) do if not s.safe(g.pos,{hazard},0) then\n    if threatened then return nil end\n    threatened=g\n   else other=g end\n  end\n  if not threatened or not other then return nil end\n  return threatened,other\n end\n function s.clear()\n  for _,id in ipairs(s.draws) do Argus.deleteTimedShape(id) end\n  s.draws={};s.goal=nil;s.goalUntil=nil\n end\n function s.safe(p,hazards,margin)\n  margin=margin or .6\n  for _,a in ipairs(hazards) do\n   local dx,dz=p.x-a.x,p.z-a.z\n   local distance=math.sqrt(dx*dx+dz*dz)\n   local f=dx*math.sin(a.h or 0)+dz*math.cos(a.h or 0)\n   local r=dx*math.cos(a.h or 0)-dz*math.sin(a.h or 0)\n   if a.kind=='cross' and (math.abs(f)<=5+margin or math.abs(r)<=5+margin) then return false end\n   if a.kind=='donut' and distance>=5-margin and distance<=60+margin then return false end\n   if a.kind=='cone' and distance<=60+margin and (distance<=margin or f/distance>=math.cos(a.angle/2+math.asin(math.min(1,margin/distance)))) then return false end\n   if a.kind=='yellow' and distance<=60+margin then\n    for i=0,3 do\n     local h=(a.h or 0)+math.pi/4+i*math.pi/2\n     local dot=dx*math.sin(h)+dz*math.cos(h)\n     if distance<=margin or dot/distance>=math.cos(math.pi/8+math.asin(math.min(1,margin/distance))) then return false end\n    end\n   end\n   if a.kind=='water' and math.abs(dx)<=4+margin then return false end\n  end\n  return true\n end\n function s.hazards(predictPuffs)\n  local hazards={}\n  for _,cid in ipairs({11369,11370}) do\n   for _,e in pairs(s.entities(cid)) do\n    if e.pos then\n     local info=e.castinginfo\n     local id=info and info.channeltime<info.casttime-.05 and info.channelingid or 0\n     local a={x=e.pos.x,z=e.pos.z,h=e.pos.h}\n     if (id==30568 or id==30603) then a.kind='cross'\n     elseif (id==30569 or id==30604) then a.kind='donut'\n     elseif (id==30570 or id==30605) or (id==30557 or id==30592) or (id==30547 or id==30582) or (id==30548 or id==30583) then a.kind='cone';a.angle=math.pi/4\n     elseif (id==30549 or id==30584) or (id==30550 or id==30585) then a.kind='cone';a.angle=math.pi*1.25\n     elseif predictPuffs and cid==11370 and (Argus.getEntityModel(e)==14835 or Argus.getEntityModel(e)==14838) and Argus.isEntityVisible(e) then\n      local _,_,kind=Argus.getEntityAuras(e)\n      if kind==1510 then a.kind='yellow' elseif kind==1511 then a.kind='cross' elseif kind==1512 then a.kind='donut' end\n     end\n     if a.kind then hazards[#hazards+1]=a end\n    end\n   end\n  end\n  return hazards\n end\n function s.guide(point,ms,label,hazards,bait)\n  s.clear()\n  if not point or (not bait and not s.safe(point,hazards or s.hazards(true))) then return false end\n  local player=TensorCore.mGetPlayer()\n  if not player or not player.pos then return false end\n  local drawer=TensorCore.getStaticDrawer(0xFF66FF99,2)\n  local circle=drawer:addTimedCircle(ms,point.x,point.y+.05,point.z,.4,0,false,true,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n  if circle then s.draws[#s.draws+1]=circle end\n  local distance=TensorCore.getDistance2d(player.pos,point)\n  if distance>1 then\n   local arrow=drawer:addTimedArrow(ms,player.pos.x,player.pos.y+.05,player.pos.z,TensorCore.getHeadingToTarget(player.pos,point),math.max(.1,distance-1),.8,1,1.4,0,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n   if arrow then s.draws[#s.draws+1]=arrow end\n  end\n  s.goal=point;s.goalUntil=GUI:GetTime()+ms/1000;s.goalBait=bait\n  return true\n end\n function s.pick(candidates,hazards,reference)\n  local best,score=nil,math.huge\n  for _,p in ipairs(candidates) do\n   if s.safe(p,hazards) then\n    local d=TensorCore.getDistance2d(reference,p)\n    if d<score then best=p;score=d end\n   end\n  end\n  return best\n end\n function s.cardinal(boss,ms,label)\n  local player=TensorCore.mGetPlayer();if not player then return end\n  local job=player.job\n  local angle=math.pi/2\n  if job==19 or job==21 or job==32 or job==37 then angle=math.pi\n  elseif job==24 or job==28 or job==33 or job==40 then angle=0\n  elseif job==20 or job==22 or job==30 or job==34 or job==39 or job==41 then angle=-math.pi/2 end\n  local candidates={}\n  for _,radius in ipairs({10,9,8,11,12}) do\n   for _,offset in ipairs({0,-.1,.1,-.2,.2}) do\n    candidates[#candidates+1]={x=boss.pos.x+radius*math.sin(angle+offset),y=boss.pos.y,z=boss.pos.z+radius*math.cos(angle+offset)}\n   end\n  end\n  local hazards=s.hazards(true)\n  -- The yellow boss's four diagonal cones are part of the same resolution.\n  hazards[#hazards+1]={kind='yellow',x=boss.pos.x,z=boss.pos.z,h=boss.pos.h}\n  local preferred=candidates[1]\n  s.guide(s.pick(candidates,hazards,preferred),ms,label,hazards)\n end\nend\ns.lastPulse=GUI:GetTime()\ns.raw={[11369]={},[11370]={},[11371]={}}\nfor _,e in pairs(EntityList('') or {}) do\n if s.raw[e.contentid] then s.raw[e.contentid][e.id]=true end\nend\nlocal bosses=s.entities(11369)\nlocal boss\nfor _,e in pairs(bosses or {}) do\n if (Argus.getEntityModel(e)==14834 or Argus.getEntityModel(e)==14837) and e.pos then\n  if s.seenBossID==e.id and s.seenAlive and e.hp.current==0 then s.dead=true;s.clear() end\n  if Argus.isEntityVisible(e) and (not s.mainBossID or e.id==s.mainBossID) then boss=e;break end\n end\nend\ns.boss=boss\nif not boss then return end\ns.center={x=-335,y=boss.pos.y,z=-155} -- Cactbot and observed Silkie arena coordinates.\nif s.seenAlive and boss.hp.current==0 then s.dead=true;s.clear() end\nif boss.hp.current>0 then s.seenAlive=true;s.seenBossID=boss.id end\nif boss.incombat and not s.pullStart then s.pullStart=GUI:GetTime() end\nlocal puffs={};local blues=0;local sumX,sumZ=0,0\nfor _,e in pairs(s.entities(11370)) do\n if (Argus.getEntityModel(e)==14835 or Argus.getEntityModel(e)==14838) and e.pos and Argus.isEntityVisible(e) then\n  local _,_,kind=Argus.getEntityAuras(e)\n  puffs[#puffs+1]={entity=e,kind=kind};sumX=sumX+e.pos.x;sumZ=sumZ+e.pos.z\n  if kind==1511 then blues=blues+1 end\n end\nend\ns.puffs=puffs\nif #puffs==8 or #puffs==6 then\n s.phase=3\n local minZ,maxZ=math.huge,-math.huge\n for _,p in ipairs(puffs) do minZ=math.min(minZ,p.entity.pos.z);maxZ=math.max(maxZ,p.entity.pos.z) end\n s.rowMid=(minZ+maxZ)/2\nelseif #puffs==4 and blues==4 then\n s.phase=4\nelseif #puffs==3 then\n s.phase=1\n local minX,maxX,minZ,maxZ=math.huge,-math.huge,math.huge,-math.huge\n for _,p in ipairs(puffs) do local q=p.entity.pos;minX=math.min(minX,q.x);maxX=math.max(maxX,q.x);minZ=math.min(minZ,q.z);maxZ=math.max(maxZ,q.z) end\n if math.abs(maxX-minX-25)>=1 or math.abs(maxZ-minZ-17)>=1 then s.phase=0 end\nelseif #puffs==4 then s.phase=2 end\ns.geometryReady=#puffs>0\nif #puffs==0 then s.phase=0 end\nif s.goal and not s.goalBait and GUI:GetTime()<s.goalUntil then\n if not s.safe(s.goal,s.hazards((boss.castinginfo.channelingid==30567 or boss.castinginfo.channelingid==30602))) then s.clear() end\nend\n\n",
			executeType = 2,
			name = "[State] Silkie - Guide state (GUI callback)",
			timeout = 1,
			uuid = "1f1fc086-6b79-9449-aa48-43342232c1c7",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
			},
			conditions = 
			{
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 13,
			execute = "if not _G.SildihnDrawPreferences or _G.SildihnDrawPreferences.puff2Version~=1 then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[Sildihn.Draws.lua]]\n local prior=_G.SildihnDrawPreferences\n local C=prior or {mode=1,puff2=0}\n if FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)==\"table\" then\n   if not prior and (saved.mode==0 or saved.mode==1) then C.mode=saved.mode end\n   if C.puff2==nil and (saved.puff2==0 or saved.puff2==1) then C.puff2=saved.puff2 end\n   if not prior and (saved.puff2==0 or saved.puff2==1) then C.puff2=saved.puff2 end\n  end\n end\n if C.puff2~=0 and C.puff2~=1 then C.puff2=0 end\n if _G.JacobSilkieGuide and (_G.JacobSilkieGuide.mode==0 or _G.JacobSilkieGuide.mode==1) then C.mode=_G.JacobSilkieGuide.mode end\n function C.save()\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(path,{mode=C.mode,puff2=C.puff2})\n end\n C.puff2Version=1\n _G.SildihnDrawPreferences=C;C.save()\nend\nlocal s=_G.JacobSilkieGuide\nif not s or not s.boss or s.dead then return end\nif s.pullStart and GUI:GetTime()-s.pullStart>=10 then return end\nlocal visible=GUI:Begin('Silkie - Strategies',true,GUI.WindowFlags_AlwaysAutoResize)\nif visible then\n GUI:Text('Fresh Puff 2 strategy')\n local C=_G.SildihnDrawPreferences\n if GUI:RadioButton('Matthew',C.puff2==0) then C.puff2=0;C.save() end\n if GUI:IsItemHovered() then GUI:SetTooltip('Original tether destinations, unchanged.') end\n if GUI:RadioButton('PF',C.puff2==1) then C.puff2=1;C.save() end\n if GUI:IsItemHovered() then GUI:SetTooltip('Raidplan Puff 2: diagonal puffs go outward; cardinal yellow goes clockwise with blue tail; cardinal blue goes north with green tail. Double-arrow cases choose the nearest allowed edge.') end\n GUI:Separator()\n GUI:Text('Fresh Puff 4 strategy')\n if GUI:RadioButton('Uptime (Hector)',s.mode==1) then s.mode=1;_G.SildihnDrawPreferences.mode=1;_G.SildihnDrawPreferences.save() end\n if GUI:RadioButton('Normal',s.mode==0) then s.mode=0;_G.SildihnDrawPreferences.mode=0;_G.SildihnDrawPreferences.save() end\n GUI:Text('Choose the same strategy as your party.')\nend\nGUI:End()\n",
			executeType = 2,
			name = "[GUI] Silkie - Fresh Puff 4 Strategy",
			timeout = 1,
			uuid = "8b957e2d-589b-57a3-957c-e79039a04541",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local function run()\nlocal s=_G.JacobSilkieGuide\nif s then s.clear();s.pullStart=nil;s.phase=0;s.sweepUntil=nil;s.sweepGoal=nil;s.plan1Announced=nil;s.mainBossID=nil;s.registry={[11369]={},[11370]={},[11371]={}};s.tethers={};s.side=nil;s.laneSide=nil;s.rowMid=nil end\nself.used=true\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"1970032a-9a73-4cdf-a248-28dda2836569",
								true,
							},
						},
						name = "[State] Silkie - Reset after wipe",
						uuid = "f40fcb6f-e19d-4b63-932a-8befb8ebd79b",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return _G.JacobSilkieGuide~=nil",
						dequeueIfLuaFalse = true,
						name = "Silkie guide exists",
						uuid = "1970032a-9a73-4cdf-a248-28dda2836569",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 9,
			execute = "local s=_G.JacobSilkieGuide\nif s then s.clear();s.pullStart=nil;s.phase=0;s.sweepUntil=nil;s.sweepGoal=nil;s.plan1Announced=nil;s.mainBossID=nil;s.registry={[11369]={},[11370]={},[11371]={}};s.tethers={};s.side=nil;s.laneSide=nil;s.rowMid=nil end\nself.used=true",
			name = "[State] Silkie - Reset after wipe",
			timeout = 1,
			uuid = "b03126c8-b53b-0d66-a618-7f87b86c35d1",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local function run()\nlocal s=_G.JacobSilkieGuide\nif s then s.clear();s.pullStart=nil;s.phase=0;s.sweepUntil=nil;s.sweepGoal=nil;s.plan1Announced=nil;s.mainBossID=nil;s.registry={[11369]={},[11370]={},[11371]={}};s.tethers={};s.side=nil;s.laneSide=nil;s.rowMid=nil;s.dead=false;s.seenAlive=false;s.center=nil;s.boss=nil end\nself.used=true\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"0352fd90-e6e8-48d9-8864-947edc254b3f",
								true,
							},
						},
						name = "[State] Silkie - Reset instance",
						uuid = "8fb43f8b-6e7d-423c-8d7b-18cb8960ab70",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return _G.JacobSilkieGuide~=nil",
						dequeueIfLuaFalse = true,
						name = "Silkie guide exists",
						uuid = "0352fd90-e6e8-48d9-8864-947edc254b3f",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 11,
			execute = "local s=_G.JacobSilkieGuide\nif s then s.clear();s.pullStart=nil;s.phase=0;s.sweepUntil=nil;s.sweepGoal=nil;s.plan1Announced=nil;s.mainBossID=nil;s.registry={[11369]={},[11370]={},[11371]={}};s.tethers={};s.side=nil;s.laneSide=nil;s.rowMid=nil;s.dead=false;s.seenAlive=false;s.center=nil;s.boss=nil end\nself.used=true",
			name = "[State] Silkie - Reset instance",
			timeout = 1,
			uuid = "bd028ea8-7c30-73a9-a3ec-b6a7926d6c65",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=_G.JacobSilkieGuide\nlocal boss=TensorCore.mGetEntity(eventArgs.entityID)\nif not s or not boss or (Argus.getEntityModel(boss)~=14834 and Argus.getEntityModel(boss)~=14837) then self.used=true;return end\nif not s.pullStart then s.pullStart=GUI:GetTime() end\nlocal id=eventArgs.spellID\nif (id==30566 or id==30601) then\n s.stage=nil;s.side=nil;s.tethers={};s.sweepUntil=nil;s.sweepGoal=nil;s.plan1Announced=nil;s.rowMid=nil;s.laneSide=nil;s.clear()\n s.phase=0\nelseif (id==30543 or id==30578) and s.phase==3 then\n s.tankSide=nil\nelseif (id==30543 or id==30578) and s.phase==1 then\n local hazards=s.hazards(true)\n local candidates={}\n for _,p in ipairs(s.puffs or {}) do\n  if p.kind==1512 then\n   for x=-3,3,.5 do for z=-3,3,.5 do candidates[#candidates+1]={x=p.entity.pos.x+x,y=p.entity.pos.y,z=p.entity.pos.z+z} end end\n  end\n end\n local player=TensorCore.mGetPlayer()\n if player and s.guide(s.pick(candidates,hazards,player.pos),9000,'Remaining green puff',hazards) then AnyoneCore.Shotcall('Go green',true,4,false) end\nelseif (id==30558 or id==30593) and s.phase==3 and s.laneSide then\n -- Target-selection event 31227 gives each player their precise place in the line.\n AnyoneCore.Shotcall('Stack',true,4,false)\nelseif (id==30567 or id==30602) and (s.phase==1 or s.phase==3 or s.phase==4) then\n if not s.geometryReady then s.clear();self.used=true;return end\n local hazards=s.hazards(true)\n local candidates={}\n local player=TensorCore.mGetPlayer()\n if not player then self.used=true;return end\n if s.phase==3 then\n  local active={}\n  for _,e in ipairs(s.entities(11370)) do\n   if (Argus.getEntityModel(e)==14835 or Argus.getEntityModel(e)==14838) and Argus.isEntityVisible(e) then\n    local _,_,kind=Argus.getEntityAuras(e)\n    if kind==1510 or kind==1511 or kind==1512 then active[#active+1]={entity=e,kind=kind} end\n   end\n  end\n  if #active==2 then\n   local lane=(active[1].entity.pos.x+active[2].entity.pos.x)/2\n   s.laneSide=lane<s.center.x and -1 or 1\n   s.rowMid=(active[1].entity.pos.z+active[2].entity.pos.z)/2\n   -- The hose fronts have passed the puff rows by this cast. Blue crosses can\n   -- require stepping sideways out of the original unwashed column.\n   for dx=-19,19,.5 do for dz=-19,19,.5 do\n    candidates[#candidates+1]={x=s.center.x+dx,y=boss.pos.y,z=s.center.z+dz}\n   end end\n  elseif #active>=6 then\n   for x=-4,4,.5 do for z=-4,4,.5 do candidates[#candidates+1]={x=boss.pos.x+x,y=boss.pos.y,z=boss.pos.z+z} end end\n  end\n elseif s.phase==1 then\n  for _,p in ipairs(s.puffs) do\n   if p.kind==1512 then\n    for x=-4,4,.5 do for z=-4,4,.5 do candidates[#candidates+1]={x=p.entity.pos.x+x,y=boss.pos.y,z=p.entity.pos.z+z} end end\n   end\n  end\n else\n  -- Uptime finishes in the small safe area north of Silkie, inside the donut.\n  if s.mode==1 then\n   for z=-3.5,-1,.25 do for x=-1.5,1.5,.25 do candidates[#candidates+1]={x=boss.pos.x+x,y=boss.pos.y,z=boss.pos.z+z} end end\n  else\n   for x=-4,4,.5 do for z=-4,4,.5 do candidates[#candidates+1]={x=boss.pos.x+x,y=boss.pos.y,z=boss.pos.z+z} end end\n  end\n end\n local _,tail=Argus.getEntityAuras(boss)\n if tail==1502 then hazards[#hazards+1]={kind='donut',x=boss.pos.x,z=boss.pos.z,h=0}\n elseif tail==1501 then hazards[#hazards+1]={kind='cross',x=boss.pos.x,z=boss.pos.z,h=boss.pos.h} end\n local reference=player.pos\n if s.phase==4 and s.mode==1 then reference={x=boss.pos.x,y=boss.pos.y,z=boss.pos.z-3.5} end\n local goal=s.pick(candidates,hazards,reference)\n s.lastSpreeGuide={phase=s.phase,time=GUI:GetTime(),candidateCount=#candidates,hazardCount=#hazards,goal=goal}\n s.guide(goal,(eventArgs.channelTimeMax+.3)*1000,s.phase==4 and s.mode==1 and 'Max north' or 'Safe spot',hazards)\nelseif ((id==30545 or id==30580) or (id==30546 or id==30581)) and s.phase==4 then\n if s.mode==1 then\n  local x,y,z,active=Argus.getWaymarkInfo(1)\n  if active then\n   s.p4Bait={x=x,y=boss.pos.y,z=math.max(s.center.z-19,z-.25)}\n   s.p4Origins={}\n   for _,p in ipairs(s.puffs or {}) do s.p4Origins[p.entity.id]={x=p.entity.pos.x,z=p.entity.pos.z} end\n   s.guide(s.p4Bait,10000,'Bait behind A',{},true)\n   AnyoneCore.Shotcall('Bait behind A',true,4,false)\n  else s.clear() end\n end\nend\nself.used=true\n",
						conditions = 
						{
							
							{
								"1115fe1b-a490-432a-9ba3-0ddf42f1258d",
								true,
							},
							
							{
								"1519c0d0-0779-8cc7-ad97-910717f8c4eb",
								true,
							},
							
							{
								"90d9993e-d417-d73f-ade2-6f55c872fe6e",
								true,
							},
							
							{
								"99280061-a6d5-19a2-a0a5-d28977d1a0c8",
								true,
							},
						},
						name = "Guidance",
						uuid = "778a5481-7fd9-ea5e-850d-b2ba08693a8f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						uuid = "1519c0d0-0779-8cc7-ad97-910717f8c4eb",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							30566,
							30543,
							30558,
							30567,
							30545,
							30546,
							30601,
							30578,
							30593,
							30602,
							30580,
							30581,
						},
						uuid = "90d9993e-d417-d73f-ade2-6f55c872fe6e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=_G.JacobSilkieGuide\nreturn not not (s and ((eventArgs.spellID==30566 or eventArgs.spellID==30601) or s.geometryReady))",
						name = "Puff geometry ready",
						uuid = "99280061-a6d5-19a2-a0a5-d28977d1a0c8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "1115fe1b-a490-432a-9ba3-0ddf42f1258d",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 3,
			name = "[Draw] Silkie - Puff 1 3 4 Stage Guidance",
			timeout = 1,
			uuid = "3893687a-c0ec-6da7-bda6-e9eeaf1cdea2",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=_G.JacobSilkieGuide\nlocal helper=TensorCore.mGetEntity(eventArgs.entityID)\nif not s or not helper or not s.boss then self.used=true;return end\nlocal boss=s.boss\nlocal hazards=s.hazards(false)\nhazards[#hazards+1]={kind='cone',x=helper.pos.x,z=helper.pos.z,h=helper.pos.h,angle=math.pi*1.25}\nlocal choices={}\nif s.phase==4 and s.mode==1 then\n -- A five-yalm tile corner, on the safe flank, common to all four players.\n if s.p4Bait then\n  local safeSide=math.sin(helper.pos.h)>0 and -1 or 1\n  -- Small lateral step in the pocket behind the north-positioned boss.\n  local point\n  if safeSide==1 then\n   point={x=-328.17,y=471,z=-165.17}\n  else\n   point={x=-342.06,y=471,z=-165.67}\n  end\n  if math.abs(point.x-s.center.x)<=19 and math.abs(point.z-s.center.z)<=19 then choices[#choices+1]=point end\n end\nelse\n for _,side in ipairs({-1,1}) do\n  choices[#choices+1]={x=boss.pos.x+side*math.cos(boss.pos.h)*5,y=boss.pos.y,z=boss.pos.z-side*math.sin(boss.pos.h)*5}\n end\nend\nif s.phase==4 and s.mode==1 then s.p4AcrossSide=math.sin(helper.pos.h)>0 and -1 or 1 end\nlocal chosen=s.pick(choices,hazards,boss.pos)\nif not chosen then s.lastP4Blocked={time=GUI:GetTime(),phase=s.phase,reason='Bait intersects last swipe',bait=s.p4Bait,helper={x=helper.pos.x,z=helper.pos.z,h=helper.pos.h}};s.clear();self.used=true;return end\ns.side=chosen.x>=boss.pos.x and 1 or -1\ns.sweepGoal=chosen\nif s.phase==4 and s.mode==1 then s.p4AcrossPoint=chosen end\ns.sweepUntil=GUI:GetTime()+eventArgs.channelTimeMax\nif s.phase==4 and s.mode==0 then\n local puff=TensorCore.mGetEntity(s.tethers[TensorCore.mGetPlayer().id] or 0)\n if puff then\n  -- The puff jumps ten yalms; stand just to its safe side, not at its landing spot.\n  s.guide({x=puff.pos.x+s.side*1.5,y=puff.pos.y,z=puff.pos.z},eventArgs.channelTimeMax*1000,'Send puff sideways',{},true)\n end\nelse\n s.guide(chosen,(eventArgs.channelTimeMax+(s.phase==4 and s.mode==1 and 3 or 0))*1000,s.phase==4 and s.mode==1 and 'Safe side' or 'Safe flank',hazards)\nend\nlocal direction=s.side==1 and 'Right' or 'Left'\nif s.phase==4 and s.mode==1 then AnyoneCore.Shotcall(s.p4AcrossSide==-1 and 'Left' or 'Right',true,4,false) else AnyoneCore.Shotcall(s.phase==1 and (direction..', stack') or direction,true,4,false) end\nself.used=true\n",
						conditions = 
						{
							
							{
								"202179a1-1fcd-45d0-b34f-e16ab2a7407f",
								true,
							},
							
							{
								"a6cbabdf-8f0f-17c2-b165-8a1fc097b094",
								true,
							},
							
							{
								"a5700ab4-3a08-ce8f-a3b1-2056dc287f3a",
								true,
							},
							
							{
								"a7d04531-e894-423e-af75-d527ef7006e7",
								true,
							},
						},
						name = "Guidance",
						uuid = "5ff34d14-0a09-0b8e-9626-a80d425c1d49",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						uuid = "a6cbabdf-8f0f-17c2-b165-8a1fc097b094",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							30549,
							30550,
							30584,
							30585,
						},
						uuid = "a5700ab4-3a08-ce8f-a3b1-2056dc287f3a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=_G.JacobSilkieGuide\nreturn s and s.geometryReady and (s.phase==1 or s.phase==4)",
						name = "Puff 1 or 4 geometry",
						uuid = "a7d04531-e894-423e-af75-d527ef7006e7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "202179a1-1fcd-45d0-b34f-e16ab2a7407f",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 3,
			name = "[Draw/Call] Silkie - Safe Squeaky Clean Flank",
			timeout = 1,
			uuid = "8c4ac0cc-43c7-e986-9e80-f4a3fde235f7",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=_G.JacobSilkieGuide\nlocal player=TensorCore.mGetPlayer()\nif not s or not player or not s.boss or s.phase~=4 or not s.geometryReady then self.used=true;return end\ns.tethers[eventArgs.newTargetID]=eventArgs.sourceEntityID\nif eventArgs.newTargetID~=player.id then self.used=true;return end\nlocal puff=TensorCore.mGetEntity(eventArgs.sourceEntityID)\nlocal sweeping=s.sweepUntil and GUI:GetTime()<s.sweepUntil\nlocal channel=s.boss.castinginfo.channelingid\nif s.mode==1 then\n -- Tethers can arrive after Squeaky Clean has started: never send players back under the boss then.\n if not sweeping and (channel~=30545 and channel~=30580) and (channel~=30546 and channel~=30581) then\n  local x,y,z,active=Argus.getWaymarkInfo(1)\n  if active then s.p4Bait={x=x,y=s.boss.pos.y,z=math.max(s.center.z-19,z-.25)};s.guide(s.p4Bait,8000,'Bait behind A',{},true) end\n end\nelseif puff then\n if sweeping and s.side then s.guide({x=puff.pos.x+s.side*1.5,y=puff.pos.y,z=puff.pos.z},math.max(1,(s.sweepUntil-GUI:GetTime())*1000),'Send puff sideways',{},true)\n elseif (channel~=30545 and channel~=30580) and (channel~=30546 and channel~=30581) then s.guide(puff.pos,1500,'Your puff',{},true) end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"baf7f839-4538-4309-a845-350330e4581b",
								true,
							},
							
							{
								"f9efbda1-0cf6-0ec9-817f-73bbd4cbb1d9",
								true,
							},
						},
						name = "Guidance",
						uuid = "d4dff3b0-e823-bf64-96e7-d88301466e64",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.sourceEntityContentID==11370 and eventArgs.newTetherID>0 and eventArgs.newTargetID>0",
						dequeueIfLuaFalse = true,
						name = "New puff tether",
						uuid = "f9efbda1-0cf6-0ec9-817f-73bbd4cbb1d9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "baf7f839-4538-4309-a845-350330e4581b",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 15,
			name = "[Draw] Silkie - Puff 4 Tether Preparation",
			timeout = 1,
			uuid = "e9af8f41-fa88-90b9-b84d-6311190914c5",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=_G.JacobSilkieGuide\nlocal player=TensorCore.mGetPlayer()\nif not s or not s.boss or not player or s.phase~=4 then self.used=true;return end\nlocal hazards=s.hazards(true)\nlocal candidates={}\nif s.mode==1 and s.p4Bait then\n candidates[#candidates+1]={x=-334.85,y=471,z=-173.91}\nelse\n hazards[#hazards+1]={kind='donut',x=s.boss.pos.x,z=s.boss.pos.z,h=0}\n for x=-4,4,.5 do for z=-4,4,.5 do candidates[#candidates+1]={x=s.boss.pos.x+x,y=s.boss.pos.y,z=s.boss.pos.z+z} end end\nend\nlocal goal=s.pick(candidates,hazards,player.pos)\ns.lastP4Across={time=GUI:GetTime(),goal=goal,side=s.p4AcrossSide,hazardCount=#hazards}\nif s.guide(goal,6500,s.mode==1 and 'Max north' or 'Safe side',hazards) then AnyoneCore.Shotcall(s.mode==1 and 'North' or 'Safe side',true,3,false) end\nself.used=true",
						conditions = 
						{
							
							{
								"1162571c-325c-472f-a3c2-916806e2381b",
								true,
							},
							
							{
								"0525e6b9-1d71-1b12-95cb-862721819aee",
								true,
							},
							
							{
								"4f94d2a3-d2a0-3d3a-b98a-ea62e4c658e6",
								true,
							},
							
							{
								"10d3b6a3-c49a-c34d-adb5-4533ff875613",
								true,
							},
						},
						name = "Guidance",
						uuid = "a5a6c74a-36fd-b10d-afd2-81591c029372",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						uuid = "0525e6b9-1d71-1b12-95cb-862721819aee",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							30549,
							30550,
							30584,
							30585,
						},
						uuid = "4f94d2a3-d2a0-3d3a-b98a-ea62e4c658e6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=_G.JacobSilkieGuide\nif not s or s.phase~=4 then return false end\nif s.mode~=1 then return true end\nif not s.p4Origins or not s.puffs then return false end\nlocal required,landed=0,0\nfor playerID,puffID in pairs(s.tethers or {}) do\n local player=TensorCore.mGetEntity(playerID)\n if player and player.hp.current>0 then\n  required=required+1\n  local puff=TensorCore.mGetEntity(puffID)\n  local origin=s.p4Origins[puffID]\n  if puff and origin and (puff.pos.x-origin.x)^2+(puff.pos.z-origin.z)^2>=.25 then landed=landed+1 end\n end\nend\nreturn required>0 and landed==required",
						name = "Living players puffs launching",
						uuid = "10d3b6a3-c49a-c34d-adb5-4533ff875613",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "1162571c-325c-472f-a3c2-916806e2381b",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 2,
			name = "[Draw] Silkie - Puff 4 After Final Swipe",
			timeout = 3,
			uuid = "ff99eeda-269a-0744-86b8-b10f9e23df31",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=_G.JacobSilkieGuide\nlocal player=TensorCore.mGetPlayer()\nif not s or not player or s.phase~=3 then self.used=true;return end\nlocal hoses={}\nfor _,hose in pairs(s.entities(11371) or {}) do\n if hose.pos and Argus.isEntityVisible(hose) then hoses[#hoses+1]={kind='water',x=hose.pos.x,z=hose.pos.z} end\nend\nif #hoses~=3 or not s.puffs or #s.puffs~=8 then self.used=true;return end\nlocal choices={}\nfor _,p in ipairs(s.puffs) do choices[#choices+1]={x=p.entity.pos.x,y=p.entity.pos.y,z=math.max(s.center.z-18,math.min(s.center.z+18,player.pos.z))} end\ns.guide(s.pick(choices,hoses,player.pos),12000,'No hose above',hoses)\nAnyoneCore.Shotcall('Safe lane',true,4,false)\nself.used=true",
						conditions = 
						{
							
							{
								"19bf5ca3-3767-4ab0-9200-5092a331bb92",
								true,
							},
							
							{
								"d48d576f-8f66-72da-acb3-b11b8776f439",
								true,
							},
							
							{
								"0520af0a-47c1-3cc4-a57f-cbb55e1dccba",
								true,
							},
							
							{
								"95b95720-1d1b-737d-a364-81515267ed5c",
								true,
							},
						},
						name = "Guidance",
						uuid = "a7514a4c-7891-dae3-a81c-85ee5b6321ca",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 11371,
						uuid = "d48d576f-8f66-72da-acb3-b11b8776f439",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							30574,
							30609,
						},
						uuid = "0520af0a-47c1-3cc4-a57f-cbb55e1dccba",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=_G.JacobSilkieGuide\nif not s or s.phase~=3 or not s.puffs or #s.puffs~=8 then return false end\nlocal n=0\nfor _,e in ipairs(s.entities(11371)) do if Argus.isEntityVisible(e) then n=n+1 end end\nreturn n==3",
						name = "All hoses and puffs ready",
						uuid = "95b95720-1d1b-737d-a364-81515267ed5c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "19bf5ca3-3767-4ab0-9200-5092a331bb92",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 3,
			name = "[Draw/Call] Silkie - Puff 3 Water Safe Lane",
			throttleTime = 2000,
			timeout = 3,
			uuid = "06c87019-1fcf-b64f-869d-e2316184b30a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Alert",
						alertDuration = 8000,
						alertPriority = 3,
						alertTTS = true,
						alertText = "Keep moving",
						conditions = 
						{
							
							{
								"47d3a618-c542-4610-9e07-42afcef56c4f",
								true,
							},
							
							{
								"b63b97cc-a2e7-fbbf-9c34-5b0f4062c41d",
								true,
							},
							
							{
								"df59806d-acbf-533a-a289-e3d5a28edce8",
								true,
							},
							
							{
								"417ad5b9-8919-63e9-8099-4a6308e07d99",
								true,
							},
							
							{
								"29f062c8-4781-aba8-b379-8e834123593b",
								true,
							},
						},
						uuid = "bac65605-9092-3904-a15b-a4a605ddbd95",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						uuid = "b63b97cc-a2e7-fbbf-9c34-5b0f4062c41d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30558,
						spellIDList = 
						{
							30558,
							30593,
						},
						uuid = "df59806d-acbf-533a-a289-e3d5a28edce8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local boss=TensorCore.mGetEntity(eventArgs.entityID)\nif not boss or (Argus.getEntityModel(boss)~=14834 and Argus.getEntityModel(boss)~=14837) then return false end\nlocal _,tail=Argus.getEntityAuras(boss)\nlocal s=_G.JacobSilkieGuide\nreturn tail==1501 or (s~=nil and s.phase==2)",
						dequeueIfLuaFalse = true,
						name = "Blue tail or Puff 2 stack",
						uuid = "417ad5b9-8919-63e9-8099-4a6308e07d99",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nreturn e~=nil and (e.castinginfo.channelingid==30558 or e.castinginfo.channelingid==30593)",
						name = "Slippery Soap started",
						uuid = "29f062c8-4781-aba8-b379-8e834123593b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "47d3a618-c542-4610-9e07-42afcef56c4f",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 3,
			name = "[Call] Silkie - Slippery Soap Move Early",
			timeout = 6,
			uuid = "8a0e6e39-a299-0d72-abf4-26974f1318e7",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=_G.JacobSilkieGuide\nif s and s.boss then s.cardinal(s.boss,3500,\"Spread\") end\nself.used=true",
						conditions = 
						{
							
							{
								"94eedac9-b6d3-4cb4-8125-096d54b25ef1",
								true,
							},
							
							{
								"0466863e-85cd-68b5-a7bd-d902b6d7fca0",
								true,
							},
							
							{
								"b97203be-ac3c-42ce-8012-517dd0b4cd22",
								true,
							},
							
							{
								"53b1e03d-891a-333b-910b-b23882f83331",
								true,
							},
						},
						name = "AoE-checked spread position",
						uuid = "fda29dec-293c-0f35-b0af-9f61aab78ea5",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 2,
						eventBuffID = 587,
						uuid = "0466863e-85cd-68b5-a7bd-d902b6d7fca0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if eventArgs.kind~=\"Gain\" then return false end\nlocal player=TensorCore.mGetPlayer()\nlocal s=_G.JacobSilkieGuide\nreturn not not (player and eventArgs.entityID==player.id and s and s.boss and not s.dead and s.boss.incombat)",
						dequeueIfLuaFalse = true,
						name = "Local player in Silkie",
						uuid = "b97203be-ac3c-42ce-8012-517dd0b4cd22",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=_G.JacobSilkieGuide\nif not s or not s.boss then return false end\nlocal b=s.boss\nlocal now=GUI:GetTime()\nlocal w=s.spreadLanding\nif not w or now-w.sample>1 then\n s.clear()\n s.spreadLanding={x=b.pos.x,z=b.pos.z,start=now,since=now,sample=now}\n return false\nend\nif (b.pos.x-w.x)^2+(b.pos.z-w.z)^2>.0025 then w.since=now end\nw.x=b.pos.x;w.z=b.pos.z;w.sample=now\nreturn now-(w.start or w.since)>=.8 and now-w.since>=.15",
						name = "Dash position settled",
						uuid = "53b1e03d-891a-333b-910b-b23882f83331",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "94eedac9-b6d3-4cb4-8125-096d54b25ef1",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 8,
			name = "[Draw] Silkie - Forked Lightning Safe Spreads",
			timeout = 2.5,
			uuid = "3af880f4-2688-5fdb-a462-c9bcaea72427",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=_G.JacobSilkieGuide\nif not s then self.used=true;return end\nlocal id,cid=eventArgs.entityID,eventArgs.entityContentID\nlocal e=TensorCore.mGetEntity(id)\nif cid==11369 and e and (Argus.getEntityModel(e)==14834 or Argus.getEntityModel(e)==14837) then\n if s.mainBossID and s.mainBossID~=id then\n  s.clear();s.phase=0;s.rowMid=nil;s.laneSide=nil;s.registry={[11369]={},[11370]={},[11371]={}}\n end\n s.mainBossID=id\nend\ns.registry[cid]=s.registry[cid] or {}\ns.registry[cid][id]=true\nself.used=true",
						conditions = 
						{
							
							{
								"50a5432b-d12c-408f-9b58-b45a316cbe6d",
								true,
							},
							
							{
								"a7ad5d8f-4285-9365-9bc0-c37cff252b0f",
								true,
							},
						},
						name = "Track mechanic actor",
						uuid = "5dc9d5c9-4f1c-eac8-b51e-dc0a46c330fe",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.entityContentID==11369 or eventArgs.entityContentID==11370 or eventArgs.entityContentID==11371",
						dequeueIfLuaFalse = true,
						name = "Silkie mechanic entity",
						uuid = "a7ad5d8f-4285-9365-9bc0-c37cff252b0f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "50a5432b-d12c-408f-9b58-b45a316cbe6d",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 5,
			name = "[State] Silkie - Track add entity",
			timeout = 1,
			uuid = "7f9c55b1-a0f7-b168-9b3a-66ea306fc9aa",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=_G.JacobSilkieGuide\nif not s then self.used=true;return end\nlocal id,cid=eventArgs.entityID,eventArgs.entityContentID\nlocal e=TensorCore.mGetEntity(id)\nif cid==11369 and e and (Argus.getEntityModel(e)==14834 or Argus.getEntityModel(e)==14837) then\n if s.mainBossID and s.mainBossID~=id then\n  s.clear();s.phase=0;s.rowMid=nil;s.laneSide=nil;s.registry={[11369]={},[11370]={},[11371]={}}\n end\n s.mainBossID=id\nend\ns.registry[cid]=s.registry[cid] or {}\ns.registry[cid][id]=true\nself.used=true",
						conditions = 
						{
							
							{
								"bd6e759a-6271-4036-81ea-4ec815e33169",
								true,
							},
							
							{
								"cbab5f8d-85b1-ce69-aa67-c120920abdbb",
								true,
							},
						},
						name = "Track mechanic actor",
						uuid = "9b9689f7-da7b-c2f1-8c66-587673ae6340",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.entityContentID==11369 or eventArgs.entityContentID==11370 or eventArgs.entityContentID==11371",
						dequeueIfLuaFalse = true,
						name = "Silkie mechanic entity",
						uuid = "cbab5f8d-85b1-ce69-aa67-c120920abdbb",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "bd6e759a-6271-4036-81ea-4ec815e33169",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 25,
			name = "[State] Silkie - Track aura entity",
			timeout = 1,
			uuid = "74d9d80d-c515-d733-a1e1-99e11acdb226",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=_G.JacobSilkieGuide\nif not s then self.used=true;return end\nlocal id,cid=eventArgs.entityID,eventArgs.entityContentID\nlocal e=TensorCore.mGetEntity(id)\nif cid==11369 and e and (Argus.getEntityModel(e)==14834 or Argus.getEntityModel(e)==14837) then\n if s.mainBossID and s.mainBossID~=id then\n  s.clear();s.phase=0;s.rowMid=nil;s.laneSide=nil;s.registry={[11369]={},[11370]={},[11371]={}}\n end\n s.mainBossID=id\nend\ns.registry[cid]=s.registry[cid] or {}\ns.registry[cid][id]=true\nself.used=true",
						conditions = 
						{
							
							{
								"519e756a-8113-4c50-9b95-0d9969d86958",
								true,
							},
							
							{
								"fc73aa84-5895-3035-a488-86e12d3d52a2",
								true,
							},
						},
						name = "Track mechanic actor",
						uuid = "0511a3a1-a53b-a9dc-b7a8-5f331fc766da",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.entityContentID==11369 or eventArgs.entityContentID==11370 or eventArgs.entityContentID==11371",
						dequeueIfLuaFalse = true,
						name = "Silkie mechanic entity",
						uuid = "fc73aa84-5895-3035-a488-86e12d3d52a2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "519e756a-8113-4c50-9b95-0d9969d86958",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 3,
			name = "[State] Silkie - Track channel entity",
			timeout = 1,
			uuid = "662ca10c-b237-dc32-9c2f-d8bcc43d47fc",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=_G.JacobSilkieGuide\nif not s or not s.boss then self.used=true;return end\nlocal unsafe,safe=s.plan1()\nif not unsafe then self.used=true;return end\nlocal key=tostring(unsafe.id)..':'..tostring(safe.id)\nif s.plan1Announced==key then self.used=true;return end\nlocal function direction(e)\n if e.pos.z<s.center.z then return 'North' end\n return e.pos.x>s.center.x and 'South-east' or 'South-west'\nend\ns.plan1Announced=key\ns.guide(unsafe.pos,9000,'Stack puff',{},true)\nAnyoneCore.Shotcall('Stack '..direction(unsafe),true,5,false)\nself.used=true",
						conditions = 
						{
							
							{
								"1da1c68f-d5a0-441f-b05b-14446f418b70",
								true,
							},
							
							{
								"80e11448-fa90-c711-a523-c5618c57a94f",
								true,
							},
							
							{
								"a4f9237f-088b-3e07-9447-e47a1b768810",
								true,
							},
						},
						name = "Stack puff direction",
						uuid = "4972e470-464d-2f0b-bf54-ba83cfc6bc25",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.entityContentID==11370 and eventArgs.newActiveAura2==1512",
						dequeueIfLuaFalse = true,
						name = "Puff turns green",
						uuid = "80e11448-fa90-c711-a523-c5618c57a94f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=_G.JacobSilkieGuide\nreturn s and s.plan1()~=nil",
						name = "Puff 1 layout ready",
						uuid = "a4f9237f-088b-3e07-9447-e47a1b768810",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "1da1c68f-d5a0-441f-b05b-14446f418b70",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 25,
			name = "[Draw/Call] Silkie - Puff 1 Stack Preparation",
			timeout = 1,
			uuid = "98f14e6c-cabe-7fc6-a74c-aa377075e276",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=_G.JacobSilkieGuide\nlocal player=TensorCore.mGetPlayer()\nif not s or not player then self.used=true;return end\nlocal tank=player.job==19 or player.job==21 or player.job==32 or player.job==37\nlocal side=s.tankSide\nif not side then self.used=true;return end\nlocal x=s.center.x-side*15\nif eventArgs.targetID==player.id then x=s.center.x-side*18\nelseif tank then x=s.center.x+side*16 end\ns.guide({x=x,y=player.pos.y,z=s.rowMid},eventArgs.spellID==31227 and 5500 or 1,'Line stack',{},true)\nself.used=true",
						conditions = 
						{
							
							{
								"117a83bc-1326-4509-bdc5-e3560073cf36",
								true,
							},
							
							{
								"18f32391-f903-d689-b85f-2235c65eaedd",
								true,
							},
							
							{
								"d04d1df4-4391-84b1-9bc3-51c555e09a7b",
								true,
							},
							
							{
								"e7fb37b5-cbd4-973a-a944-d58cb3f84256",
								true,
							},
						},
						name = "Puff 3 positioning",
						uuid = "367652ae-007f-1f67-a7e3-455374aaf23d",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						uuid = "18f32391-f903-d689-b85f-2235c65eaedd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 2,
						eventSpellID = 31227,
						uuid = "d04d1df4-4391-84b1-9bc3-51c555e09a7b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=_G.JacobSilkieGuide\nreturn s and s.geometryReady and s.phase==3 and s.rowMid~=nil",
						name = "Puff 3 rows ready",
						uuid = "e7fb37b5-cbd4-973a-a944-d58cb3f84256",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "117a83bc-1326-4509-bdc5-e3560073cf36",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 2,
			name = "[Draw] Silkie - Puff 3 Marked Line Stack",
			timeout = 1,
			uuid = "8a846060-ac6e-a19c-99fc-7c77422026b8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=_G.JacobSilkieGuide\nlocal player=TensorCore.mGetPlayer()\nif not s or not s.boss or not player then self.used=true;return end\nlocal tank=TensorCore.mGetEntity(s.boss.targetid)\nif not tank or not (tank.job==19 or tank.job==21 or tank.job==32 or tank.job==37) then self.used=true;return end\nlocal hazards=s.hazards(true)\nlocal choices={}\nfor dx=-2,2,.5 do for dz=-2,2,.5 do\n local p={x=tank.pos.x+dx,y=tank.pos.y,z=tank.pos.z+dz}\n if math.abs(p.x-s.center.x)<=19 and math.abs(p.z-s.center.z)<=19 then choices[#choices+1]=p end\nend end\nif s.guide(s.pick(choices,hazards,tank.pos),12000,'Follow tank for IN',hazards) then AnyoneCore.Shotcall('Follow tank',true,4,false) end\nself.used=true",
						conditions = 
						{
							
							{
								"352ab81a-69c0-473f-8c41-10089c189843",
								true,
							},
							
							{
								"e3270fc8-c7e5-000d-9039-25d832e10410",
								true,
							},
							
							{
								"6c038755-7ba9-cf5e-832a-089820da203e",
								true,
							},
							
							{
								"d16ea42b-1d43-f1a1-b154-b49f9a53083e",
								true,
							},
							
							{
								"89ba9505-57df-b5d3-abc6-29471a9b7384",
								true,
							},
						},
						name = "Puff 3 positioning",
						uuid = "d108226f-45fa-f819-8588-4988b0837df8",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						uuid = "e3270fc8-c7e5-000d-9039-25d832e10410",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30563,
						spellIDList = 
						{
							30563,
							30598,
						},
						uuid = "6c038755-7ba9-cf5e-832a-089820da203e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=_G.JacobSilkieGuide\nreturn s and s.geometryReady and s.phase==3 and s.rowMid~=nil",
						name = "Puff 3 rows ready",
						uuid = "d16ea42b-1d43-f1a1-b154-b49f9a53083e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=_G.JacobSilkieGuide\nif not s or s.phase~=3 then return false end\nlocal now=GUI:GetTime()\nlocal w=s.followTankEarly\nif not w or now-w.last>1 then w={start=now};s.followTankEarly=w end\nw.last=now\nreturn now-w.start>=7.3",
						name = "Before Bracing Suds",
						uuid = "89ba9505-57df-b5d3-abc6-29471a9b7384",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "352ab81a-69c0-473f-8c41-10089c189843",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 2,
			name = "[Draw/Call] Silkie - Puff 3 Follow Tank for IN",
			timeout = 10,
			uuid = "b533d810-ee7d-3377-bed5-07f32ffab99e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=_G.JacobSilkieGuide\nlocal tank=TensorCore.mGetEntity(eventArgs.targetID)\nlocal player=TensorCore.mGetPlayer()\nif not s or not tank or not player then self.used=true;return end\ns.tankSide=tank.pos.x<s.center.x and -1 or 1\nlocal side=player.id==tank.id and s.tankSide or -s.tankSide\nlocal point={x=s.center.x+side*18,y=player.pos.y,z=s.rowMid}\nif s.guide(point,9000,'Opposite edges',{},true) then AnyoneCore.Shotcall(side<0 and 'West edge' or 'East edge',true,4,false) end\nself.used=true",
						conditions = 
						{
							
							{
								"76943ebb-9e21-4bb5-9055-095c7b9b2581",
								true,
							},
							
							{
								"72d683d2-7a5a-39b7-886b-89c3da29cda8",
								true,
							},
							
							{
								"7e965ad8-efc0-8267-9794-52b6b77fc91a",
								true,
							},
							
							{
								"521567a6-7f3e-21db-bc2b-99d57a6e9001",
								true,
							},
						},
						name = "Follow actual tank side",
						uuid = "6c1facb8-64e7-9e39-80e5-bd82563d0548",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						uuid = "72d683d2-7a5a-39b7-886b-89c3da29cda8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30543,
						spellIDList = 
						{
							30543,
							30578,
						},
						uuid = "7e965ad8-efc0-8267-9794-52b6b77fc91a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=_G.JacobSilkieGuide\nreturn s and s.geometryReady and s.phase==3 and s.rowMid~=nil",
						name = "Puff 3 rows ready",
						uuid = "521567a6-7f3e-21db-bc2b-99d57a6e9001",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "76943ebb-9e21-4bb5-9055-095c7b9b2581",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 2,
			name = "[Draw/Call] Silkie - After Carpet Beater Opposite Edges",
			timeout = 1,
			uuid = "bc209e6a-0846-f47f-9130-1175be9d378d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						actionID = 34646,
						conditions = 
						{
							
							{
								"b2a096f4-4eb5-7b0f-9901-0dfc7e86cf73",
								true,
							},
							
							{
								"7023cdcc-7898-5139-bd2e-00911f264e02",
								true,
							},
						},
						ignoreWeaveRules = true,
						targetContentID = 11369,
						targetType = "ContentID",
						uuid = "b57c2e0f-4dc4-d03e-8e96-9b055b7e4c11",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=_G.JacobSilkieGuide\nlocal p=TensorCore.mGetPlayer()\nreturn not not (p and p.job==41 and s and s.boss and s.boss.incombat and not s.dead and s.pullStart and GUI:GetTime()-s.pullStart>=0 and GUI:GetTime()-s.pullStart<3)",
						dequeueIfLuaFalse = true,
						name = "Viper Silkie pull start",
						uuid = "b2a096f4-4eb5-7b0f-9901-0dfc7e86cf73",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 34646,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						dequeueIfLuaFalse = true,
						uuid = "7023cdcc-7898-5139-bd2e-00911f264e02",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			name = "[Utility] Silkie - Viper Slither at pull",
			throttleTime = 5000,
			timeout = 0.5,
			uuid = "f7e2fc46-764d-d9c0-b795-c2d4d5728ed6",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=_G.JacobSilkieGuide\nlocal p=TensorCore.mGetPlayer()\nif not s or not s.boss or not p then self.used=true;return end\nlocal b=s.boss\nlocal hazards=s.hazards(true)\nhazards[#hazards+1]={kind='cross',x=b.pos.x,z=b.pos.z,h=b.pos.h}\nlocal choices={}\nfor i=0,3 do\n local h=b.pos.h+math.pi/4+i*math.pi/2\n for _,r in ipairs({9,10,11}) do\n  local q={x=b.pos.x+math.sin(h)*r,y=b.pos.y,z=b.pos.z+math.cos(h)*r}\n  if math.abs(q.x-s.center.x)<=18 and math.abs(q.z-s.center.z)<=18 then choices[#choices+1]=q end\n end\nend\ns.guide(s.pick(choices,hazards,p.pos),2500,'Dodge cross',hazards)\nself.used=true",
						conditions = 
						{
							
							{
								"6b839737-7f6a-4ef9-b874-ecc46bb2e1f1",
								true,
							},
							
							{
								"ef49e343-59a1-4da4-9f7e-f7da1099d17a",
								true,
							},
							
							{
								"eb5176c5-a5cf-f128-a9ec-21b108158a3b",
								true,
							},
							
							{
								"a3411fd4-48d2-2bdd-a799-0685ccbc5c3d",
								true,
							},
						},
						name = "AoE checked intercardinal dodge",
						uuid = "42439d48-cf55-883f-868b-ed123f0f3bfa",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						uuid = "ef49e343-59a1-4da4-9f7e-f7da1099d17a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30560,
						spellIDList = 
						{
							30560,
							30595,
						},
						uuid = "eb5176c5-a5cf-f128-a9ec-21b108158a3b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=_G.JacobSilkieGuide\nif not s or not s.boss or s.phase~=3 then return false end\nlocal b=s.boss;local now=GUI:GetTime()\nlocal w=s.crossLanding\nif not w or now-w.sample>1 then\n s.clear();s.crossLanding={x=b.pos.x,z=b.pos.z,since=now,start=now,sample=now};return false\nend\nif (b.pos.x-w.x)^2+(b.pos.z-w.z)^2>.0025 then w.since=now end\nw.x=b.pos.x;w.z=b.pos.z;w.sample=now\nreturn now-w.start>=.8 and now-w.since>=.15",
						name = "Puff 3 dash landing",
						uuid = "a3411fd4-48d2-2bdd-a799-0685ccbc5c3d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "6b839737-7f6a-4ef9-b874-ecc46bb2e1f1",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 2,
			name = "[Draw] Silkie - Puff 3 After Dash Dodge Cross",
			throttleTime = 5000,
			timeout = 2.5,
			uuid = "8ae8a3da-bdc5-4a0f-99a5-b803d939b280",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local caster=TensorCore.mGetEntity(eventArgs.entityID)\nif not caster or not caster.pos then self.used=true;return end\nlocal spell=eventArgs.spellID\nlocal wide=spell==30549 or spell==30550 or spell==30584 or spell==30585\nlocal angle=wide and math.pi*1.25 or math.pi/4\n-- Channel reports omit approximately .3s before the cast effect in the log.\nlocal duration=math.max(1,(eventArgs.channelTimeMax+.3)*1000)\nlocal drawer=TensorCore.getStaticDrawer(0x403333FF,2)\ndrawer:addTimedCone(duration,caster.pos.x,caster.pos.y+.05,caster.pos.z,60,angle,caster.pos.h,0,false,true)\nself.used=true",
						conditions = 
						{
							
							{
								"4d388294-8107-ee01-9e86-253c7e2b1198",
								true,
							},
							
							{
								"26804dd0-9908-6ca3-87ba-09d999f8ccfb",
								true,
							},
						},
						name = "Squeaky Clean cast geometry",
						uuid = "8e1a3073-aa4b-3048-bf5e-b3bd21191104",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Squeaky Clean helper casts",
						spellIDList = 
						{
							30547,
							30548,
							30549,
							30550,
							30582,
							30583,
							30584,
							30585,
						},
						uuid = "4d388294-8107-ee01-9e86-253c7e2b1198",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						name = "Silkie caster",
						uuid = "26804dd0-9908-6ca3-87ba-09d999f8ccfb",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 3,
			name = "[Draw] Silkie - Squeaky Clean Cast Cones",
			uuid = "58ab1ec6-a0e3-ca29-b62a-18430fb584b7",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or not e.pos then self.used=true;return end\n-- Radius 4 exaflares advance south by 5.1 every .8 seconds (11 hits).\n-- The strip previews the full dangerous corridor across the playable arena.\nlocal ms=math.max(1,(eventArgs.channelTimeMax+.3+8)*1000)\nTensorCore.getStaticDrawer(0x503333FF,2):addTimedRect(ms,e.pos.x,e.pos.y+.05,-175,40,8,0,0,false,true)\nself.used=true",
						conditions = 
						{
							
							{
								"828440f8-09cd-4c67-bbeb-5314b416b192",
								true,
							},
							
							{
								"38673a97-d180-7254-9d69-d522f212e9bc",
								true,
							},
							
							{
								"d0cf5ae1-3444-0659-8f72-8760756c1486",
								true,
							},
						},
						name = "Red full lane",
						uuid = "b1fc26fc-2fd4-242e-8c0e-1ec9a9999e16",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 11371,
						name = "Eastern Ewer",
						uuid = "38673a97-d180-7254-9d69-d522f212e9bc",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Brim Over",
						spellIDList = 
						{
							30574,
							30609,
						},
						uuid = "d0cf5ae1-3444-0659-8f72-8760756c1486",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn maps",
						uuid = "828440f8-09cd-4c67-bbeb-5314b416b192",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 3,
			name = "[Draw] Silkie - Eastern Ewers Danger Lanes",
			timeout = 1,
			uuid = "6415d886-aaeb-3d6b-9ab1-b9a077f16d9a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "AnyoneCore.Shotcall('Knockback',true,5,false)\nself.used=true",
						conditions = 
						{
							
							{
								"5f58fed4-9a83-caec-b729-1d53f2bad006",
								true,
							},
							
							{
								"002e3a30-cf0a-b63e-bacf-dd8da6edd98f",
								true,
							},
						},
						name = "[Call] Silkie - Dust Bluster Knockback",
						uuid = "61d69b7b-07c8-3eb7-85dc-56126723a5b4",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "5f58fed4-9a83-caec-b729-1d53f2bad006",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Dust Bluster cast",
						spellIDList = 
						{
							30572,
							30607,
						},
						uuid = "002e3a30-cf0a-b63e-bacf-dd8da6edd98f",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 3,
			name = "[Call] Silkie - Dust Bluster Knockback",
			timeout = 2,
			uuid = "507493b5-29ad-1321-8e48-40d999db0448",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=eventArgs\nlocal boss=TensorCore.mGetEntity(e.entityID)\nlocal model=boss and Argus.getEntityModel(boss)\nif model~=14834 and model~=14837 then self.used=true;return end\nlocal _,tail=Argus.getEntityAuras(boss)\nlocal chilling=e.spellID==30552 or e.spellID==30587\nif not chilling and tail~=1501 then self.used=true;return end\nlocal finish=Now()+(e.channelTimeMax+.3)*1000\nif e.spellID==30558 or e.spellID==30593 then finish=finish+500 end\ndata.silkieBlueJump={start=finish-1400,finish=finish+600}\nself.used=true",
						conditions = 
						{
							
							{
								"17e306ea-2083-4605-8729-1d39179c7715",
								true,
							},
							
							{
								"a0693c99-0140-db3d-ba46-60e43c58a83b",
								true,
							},
						},
						name = "[Utility] Silkie - Schedule blue-tail movement",
						uuid = "2d3fc15a-0db2-d230-abde-c820fe7f733a",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						uuid = "17e306ea-2083-4605-8729-1d39179c7715",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						spellIDList = 
						{
							30552,
							30587,
							30554,
							30589,
							30558,
							30593,
						},
						uuid = "a0693c99-0140-db3d-ba46-60e43c58a83b",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 3,
			name = "[Utility] Silkie - Schedule blue-tail movement",
			timeout = 1,
			uuid = "060729fc-2630-ca7f-91ff-997e93188e5a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.silkieBlueJump\nlocal now=Now()\nlocal player=TensorCore.mGetPlayer()\nif not player or not player.alive or not player.incombat or now>s.finish then\n if s.ownsDrift then TensorDrift_SlidecastForceHold=false end\n data.silkieBlueJump=nil\n self.used=true;return\nend\nif now<s.start then self.used=true;return end\nif TensorDrift_SlidecastForceHold==false then TensorDrift_SlidecastForceHold=true;s.ownsDrift=true end\nplayer:Jump()\nself.used=true",
						conditions = 
						{
							
							{
								"f079a754-1fe8-f70e-8da9-fd8b06058646",
								true,
							},
							
							{
								"1a9e2fa8-0a43-6201-a2d4-38b0c35cff3e",
								true,
							},
						},
						name = "[Utility] Silkie - Jump through blue-tail check",
						uuid = "7e5bd335-f4a6-ebbc-a72c-b638a00c24b4",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						uuid = "f079a754-1fe8-f70e-8da9-fd8b06058646",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return data.silkieBlueJump ~= nil",
						name = "active",
						uuid = "1a9e2fa8-0a43-6201-a2d4-38b0c35cff3e",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			name = "[Utility] Silkie - Jump through blue-tail check",
			throttleTime = 200,
			timeout = 1,
			uuid = "db59a214-3659-7c8d-9c0d-cfc046ba7f8d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=eventArgs.oldData.silkieBlueJump\nif s.ownsDrift then TensorDrift_SlidecastForceHold=false end\nself.used=true",
						conditions = 
						{
							
							{
								"c1472a70-407f-d069-8283-cb6d028104b9",
								true,
							},
						},
						name = "[Utility] Silkie - Release owned movement hold",
						uuid = "11e17478-1c6a-c7c1-b9d6-f029959e158f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.oldData ~= nil and eventArgs.oldData.silkieBlueJump ~= nil",
						dequeueIfLuaFalse = true,
						name = "active",
						uuid = "c1472a70-407f-d069-8283-cb6d028104b9",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 9,
			name = "[Utility] Silkie - Release owned movement hold",
			timeout = 1,
			uuid = "650b6426-570f-2341-8fb3-fbb9d8efe32a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.silkieBlueJump\nif s and s.ownsDrift then TensorDrift_SlidecastForceHold=false end\ndata.silkieBlueJump=nil\nself.used=true",
						conditions = 
						{
							
							{
								"3c828750-87c9-d20a-8be7-bcca77b57919",
								true,
							},
						},
						name = "[Utility] Silkie - Release owned movement hold",
						uuid = "bfcf4162-4e6b-1129-b66a-ff3138726559",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return data.silkieBlueJump ~= nil",
						dequeueIfLuaFalse = true,
						name = "active",
						uuid = "3c828750-87c9-d20a-8be7-bcca77b57919",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 10,
			name = "[Utility] Silkie - Release owned movement hold",
			timeout = 1,
			uuid = "b1614041-30c2-1023-8034-7f5018a8eeff",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.silkieBlueJump\nif s and s.ownsDrift then TensorDrift_SlidecastForceHold=false end\ndata.silkieBlueJump=nil\nself.used=true",
						conditions = 
						{
							
							{
								"ba788901-dcf0-b155-ac4d-c7955c947870",
								true,
							},
						},
						name = "[Utility] Silkie - Release owned movement hold",
						uuid = "70219ef2-8d41-b7bb-8275-5c09f1ff9daa",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return data.silkieBlueJump ~= nil",
						dequeueIfLuaFalse = true,
						name = "active",
						uuid = "ba788901-dcf0-b155-ac4d-c7955c947870",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 11,
			name = "[Utility] Silkie - Release owned movement hold",
			timeout = 1,
			uuid = "991f75bb-5b17-45bb-aba8-daadd66831df",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local d=eventArgs.buffDuration\nif type(d)~=\"number\" or d<=0 then\n local e=TensorCore.mGetEntity(eventArgs.entityID)\n local b=e and TensorCore.getBuff(e,587)\n d=b and b.duration or 0\nend\nlocal ms=math.ceil(d*1000)\nif ms>0 and ms<15000 then\n TensorCore.getCachedDrawer(0x222222FF,0x222222FF,0x222222FF,0xFF2222FF,3)\n :addTimedCircleOnEnt(ms,eventArgs.entityID,5,0,false,true,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"bc544656-cbfa-4289-a201-a49585081e6a",
								true,
							},
							
							{
								"be2ee5f9-94fd-9471-8841-fb7e1d628826",
								true,
							},
						},
						name = "[Draw] Silkie - Forked Lightning spread circles",
						uuid = "961fd5ef-f938-bd13-8b86-e67464c24495",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						uuid = "bc544656-cbfa-4289-a201-a49585081e6a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.kind==\"Gain\" and eventArgs.buffID==587 and (eventArgs.ownerContentID==11366 or eventArgs.ownerContentID==11369)",
						name = "lightning",
						uuid = "be2ee5f9-94fd-9471-8841-fb7e1d628826",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 8,
			name = "[Draw] Silkie - Forked Lightning spread circles",
			timeout = 1,
			uuid = "fd86a861-eeb6-4936-8777-c8a38faef395",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=_G.JacobSilkieGuide\nlocal now=Now()\nif s.matthewLockTimer and now-s.matthewLockTimer<10000 then self.used=true;return end\ns.matthewLockTimer=now\nlocal player=TensorCore.mGetPlayer()\nAnyoneCore.addWorldTextCountdown(6800,{x=player.pos.x,y=player.pos.y+2.5,z=player.pos.z},0xFFFFFFFF,true,1.5)\nself.used=true",
						conditions = 
						{
							
							{
								"f01cdc36-3bd0-1bea-a60a-713d127cb123",
								true,
							},
							
							{
								"d8eb2185-032f-a6ca-9901-8da60012d63d",
								true,
							},
						},
						name = "[Timer] Silkie - Puff 4 personal bait lock",
						uuid = "8ae970a0-00a7-fefe-9a68-351cd8afa9a6",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						uuid = "f01cdc36-3bd0-1bea-a60a-713d127cb123",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=_G.JacobSilkieGuide\nlocal player=TensorCore.mGetPlayer()\nreturn s~=nil and s.phase==4 and player~=nil\n and (eventArgs.sourceEntityContentID==11367 or eventArgs.sourceEntityContentID==11370)\n and eventArgs.newTetherID==216 and eventArgs.newTargetID==player.id",
						name = "own",
						uuid = "d8eb2185-032f-a6ca-9901-8da60012d63d",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Silkie",
			eventType = 15,
			name = "[Timer] Silkie - Puff 4 personal bait lock",
			timeout = 1,
			uuid = "c42745f0-cb1e-9580-86cf-dafe8e4c76eb",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Sildihn criterion",
			name = "Gladiator",
			uuid = "52613516-d862-3b96-9a95-005fba68a5b5",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e then self.used=true;return end\nlocal a\nfor _,v in ipairs(Argus.getCurrentAOEs()) do if v.entityID==e.id and v.aoeID==eventArgs.spellID then a=v;break end end\nif not a then self.used=true;return end\nlocal id=eventArgs.spellID\nlocal ms=math.max(1,(e.castinginfo.casttime-e.castinginfo.channeltime+.3)*1000)\nlocal laser=id==30319 or id==30320 or id==30641 or id==30642 or id==30308 or id==30630\nlocal d=TensorCore.getStaticDrawer(laser and 0x603333FF or 0x503333FF,2)\nlocal shape\nif id==30299 or id==30300 or id==30621 or id==30622 then\n local delay=(id==30300 or id==30622) and math.max(0,ms-2000) or 0\n shape=d:addTimedCone(ms,a.x,a.y+.05,a.z,60,math.pi,a.heading,delay,false,true)\nelseif id>=30301 and id<=30306 or id>=30623 and id<=30628 then\n d=TensorCore.getStaticDrawer(0x733333FF,2)\n local n=id>=30623 and id-30623 or id-30301\n local radius=({8,13,18})[n%3+1]\n if n<3 then d=TensorCore.getStaticDrawer(0xA63333FF,2);shape=d:addTimedCircle(ms,a.x,a.y+.05,a.z,radius,0,false,true)\n else shape=d:addTimedDonut(ms,a.x,a.y+.05,a.z,radius,30,math.max(0,ms-2000),false,true) end\nelse\n local rush=id>=30296 and id<=30298 or id>=30618 and id<=30620\n local rack=id==30308 or id==30630\n shape=d:addTimedRect(ms,a.x,a.y+.05,a.z,rush and 35 or rack and 40 or 60,rush and 3 or rack and 5 or 10,a.heading,0,false,true)\nend\nif shape then\n _G.JacobGladiatorRushDraws=_G.JacobGladiatorRushDraws or {}\n local key=tostring(eventArgs.entityID)..':'..id\n local old=_G.JacobGladiatorRushDraws[key]\n if old then Argus.deleteTimedShape(old) end\n _G.JacobGladiatorRushDraws[key]=shape\nend\nself.used=true",
						conditions = 
						{
							
							{
								"de4f55f8-9a8f-1517-88d8-684835d7b42a",
								true,
							},
							
							{
								"c373005b-b0d5-4b82-9598-cfe2c3227564",
								true,
							},
							
							{
								"ed62f443-3679-7def-8ebc-4d043aaf160b",
								true,
							},
						},
						name = "[Draw] Gladiator - Might and Laser Casts",
						uuid = "a58525db-d1e3-4dfd-b507-3d7bf1d66131",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "de4f55f8-9a8f-1517-88d8-684835d7b42a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "cast",
						spellIDList = 
						{
							30299,
							30300,
							30621,
							30622,
							30319,
							30320,
							30641,
							30642,
							30308,
							30630,
							30301,
							30302,
							30303,
							30304,
							30305,
							30306,
							30623,
							30624,
							30625,
							30626,
							30627,
							30628,
						},
						uuid = "c373005b-b0d5-4b82-9598-cfe2c3227564",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "for _,a in ipairs(Argus.getCurrentAOEs()) do if a.entityID==eventArgs.entityID and a.aoeID==eventArgs.spellID then return true end end\nreturn false",
						name = "ready",
						uuid = "ed62f443-3679-7def-8ebc-4d043aaf160b",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			eventType = 3,
			name = "[Draw] Gladiator - Might and Laser Casts",
			timeout = 2,
			uuid = "237cc1dd-3664-eb2a-9332-1a7b0b450a0a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "AnyoneCore.Shotcall('Stack',true,5,false)\nif rush and drawID then\n _G.JacobGladiatorRushDraws=_G.JacobGladiatorRushDraws or {}\n local key=tostring(e.id)..':'..id\n local old=_G.JacobGladiatorRushDraws[key]\n if old then Argus.deleteTimedShape(old) end\n _G.JacobGladiatorRushDraws[key]=drawID\nend\nself.used=true",
						conditions = 
						{
							
							{
								"9758424b-c4f3-6ce1-b8ce-931a572c3ec2",
								true,
							},
							
							{
								"07994fa4-7ff6-82e5-b378-fa3d04eb3352",
								true,
							},
						},
						name = "[Call] Gladiator - Sculptor's Passion",
						uuid = "b77dbc1d-aba1-fc7f-9e40-7b60c92551a6",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "9758424b-c4f3-6ce1-b8ce-931a572c3ec2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "cast",
						spellIDList = 
						{
							30316,
							30638,
						},
						uuid = "07994fa4-7ff6-82e5-b378-fa3d04eb3352",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			eventType = 3,
			name = "[Call] Gladiator - Sculptor's Passion",
			timeout = 2,
			uuid = "7857de95-0724-5fda-a29c-d2263e2a2698",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=TensorCore.mGetEntity(eventArgs.targetID)\nif not e then self.used=true;return end\nlocal ms=(eventArgs.channelTimeMax+.3)*1000\nlocal p=TensorCore.mGetPlayer()\nif p and e.id~=p.id then TensorCore.getStaticDrawer(0x503333FF,2):addTimedCircleOnEnt(ms,e.id,8,0,false,true) end\nAnyoneCore.addWorldTextCountdown(ms,setmetatable({entityID=e.id},{__index=function(t,k) local e=TensorCore.mGetEntity(t.entityID);if not e then return 0 end;if k=='x' then return e.pos.x elseif k=='y' then return e.pos.y+1 elseif k=='z' then return e.pos.z end end}),0xFFFFFFFF,true,1)\nAnyoneCore.addTimedWorldTextOnEnt(ms,'Spread',e.id,0xFF9999FF,true,.9,2)\nif p and p.id==e.id then AnyoneCore.Shotcall('Spread',true,5,false) end\nself.used=true",
						conditions = 
						{
							
							{
								"b9db3406-ecd4-677c-a439-e37a466cc36b",
								true,
							},
							
							{
								"fa413fba-c83c-25e1-968a-f7a96facc54f",
								true,
							},
						},
						name = "[Draw/Timer] Gladiator - Nothing Beside Remains",
						uuid = "a0c60ab8-abad-b1c6-a90b-2448394fb634",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "b9db3406-ecd4-677c-a439-e37a466cc36b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "cast",
						spellIDList = 
						{
							30348,
							30653,
						},
						uuid = "fa413fba-c83c-25e1-968a-f7a96facc54f",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			eventType = 3,
			name = "[Draw/Timer] Gladiator - Nothing Beside Remains",
			timeout = 2,
			uuid = "0a8e2fdb-7e71-8516-9e89-709ce06ebdac",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local w=_G.JacobGladiatorCursePlan\nif not w then self.used=true;return end\nlocal p=w.player;local ms=math.max(1,w.remain*1000)\nif not w.guideOnly then\n if w.state.shown[w.mode] then self.used=true;return end\n w.state.shown[w.mode]=true;w.state.announced=true\n if w.mode=='stack' then w.state.guideUntil=GUI:GetTime()+math.min(ms,2500)/1000;w.state.guidePending=w.state.blueID~=p.id and w.stack.id~=p.id end\nend\nlocal red=TensorCore.getStaticDrawer(0x503333FF,2)\nlocal green=TensorCore.getStaticDrawer(0x5033FF66,2)\nlocal goal\nlocal guideMs=math.min(ms,w.mode=='spread' and 2300 or 2500)\n_G.JacobGladiatorCurseGuideDraws=_G.JacobGladiatorCurseGuideDraws or {}\nfor _,id in ipairs(_G.JacobGladiatorCurseGuideDraws) do Argus.deleteTimedShape(id) end\n_G.JacobGladiatorCurseGuideDraws={}\nif w.guideOnly then\n if w.state.blueID~=p.id and w.stack.id~=p.id then goal=w.stack.pos end\nelseif w.mode=='spread' then\n for _,e in ipairs(w.spreads) do\n  red:addTimedCircleOnEnt(ms,e.id,6,0,false,true)\n  AnyoneCore.addTimedWorldTextOnEnt(ms,'Spread',e.id,0xFF9999FF,true,.9,2)\n  AnyoneCore.addWorldTextCountdown(ms,setmetatable({entityID=e.id},{__index=function(t,k) local e=TensorCore.mGetEntity(t.entityID);if not e then return 0 end;if k=='x' then return e.pos.x elseif k=='y' then return e.pos.y+1 elseif k=='z' then return e.pos.z end end}),0xFFFFFFFF,true,1)\n end\n local j=p.job;local x,z=-35,-271\n if j==19 or j==21 or j==32 or j==37 then z=z-10\n elseif j==24 or j==28 or j==33 or j==40 then z=z+10\n elseif j==20 or j==22 or j==30 or j==34 or j==39 or j==41 then x=x-10\n else x=x+10 end\n -- Preserve cardinal assignment while respecting active Ring of Might.\n local dx,dz=x+35,z+271\n local length=math.sqrt(dx*dx+dz*dz)\n local radius=length\n for _,v in ipairs(Argus.getCurrentAOEs()) do\n  local id=v.aoeID\n  local n\n  if id>=30301 and id<=30306 then n=id-30301 elseif id>=30623 and id<=30628 then n=id-30623 end\n  if n then\n   local inner=({8,13,18})[n%3+1]\n   local e=TensorCore.mGetEntity(v.entityID)\n   local remaining=e and e.castinginfo.casttime-e.castinginfo.channeltime or 0\n   -- Follow-up donut is relevant after the initial circle clears.\n   if n<3 then radius=math.max(radius,inner+.8)\n   elseif remaining<=2.2 then radius=math.min(radius,inner-.8) end\n  end\n end\n goal={x=-35+dx/length*radius,y=p.pos.y,z=-271+dz/length*radius}\n if math.abs(goal.x+35)>19 or math.abs(goal.z+271)>19 then goal=nil end\n\nelse\n local e=w.stack\n green:addTimedCircleOnEnt(ms,e.id,5,0,false,true)\n AnyoneCore.addTimedWorldTextOnEnt(ms,'Stack',e.id,0xFF99FF99,true,.9,2)\n if w.blue then AnyoneCore.addTimedWorldTextOnEnt(ms,'Blue',w.blue.id,0xFFFFCC77,true,.9,2) end\n AnyoneCore.addWorldTextCountdown(ms,setmetatable({entityID=e.id},{__index=function(t,k) local e=TensorCore.mGetEntity(t.entityID);if not e then return 0 end;if k=='x' then return e.pos.x elseif k=='y' then return e.pos.y+1 elseif k=='z' then return e.pos.z end end}),0xFFFFFFFF,true,1)\n if w.state.blueID~=p.id and e.id~=p.id then goal=e.pos end\nend\nif goal then\n for _,v in ipairs(Argus.getCurrentAOEs()) do\n  local id=v.aoeID;local n\n  if id>=30301 and id<=30306 then n=id-30301 elseif id>=30623 and id<=30628 then n=id-30623 end\n  if n then\n   local radius=({8,13,18})[n%3+1]\n   local distance=math.sqrt((goal.x-v.x)^2+(goal.z-v.z)^2)\n   local e=TensorCore.mGetEntity(v.entityID)\n   local remaining=e and e.castinginfo.casttime-e.castinginfo.channeltime or 0\n   if n<3 and distance<radius+.6 or n>=3 and remaining<=2.2 and distance>radius-.6 then goal=nil;break end\n  end\n end\nend\nif goal then\n if w.mode=='stack' then w.state.guidePending=false end\n local d=TensorCore.getDistance2d(p.pos,goal)\n local shape=green:addTimedCircle(guideMs,goal.x,goal.y+.05,goal.z,.5,0,false,true)\n if shape then _G.JacobGladiatorCurseGuideDraws[#_G.JacobGladiatorCurseGuideDraws+1]=shape end\n if d>1 then\n  shape=green:addTimedArrow(guideMs,p.pos.x,p.pos.y+.05,p.pos.z,TensorCore.getHeadingToTarget(p.pos,goal),math.max(.1,d-1),.8,1,1.4,0,false)\n  if shape then _G.JacobGladiatorCurseGuideDraws[#_G.JacobGladiatorCurseGuideDraws+1]=shape end\n end\nend\nif not w.guideOnly then AnyoneCore.Shotcall(w.message,true,5,false) end\nself.used=true",
						conditions = 
						{
							
							{
								"3fc2a619-e470-ab32-ab6a-72099415af49",
								true,
							},
							
							{
								"aa4e0f97-f433-518b-b9fd-b468e5e5a416",
								true,
							},
						},
						name = "[Draw/Call] Gladiator - Curse Debuff Order",
						uuid = "65b7f702-1a68-2c98-864f-b77814f1204f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "3fc2a619-e470-ab32-ab6a-72099415af49",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal now=GUI:GetTime()\nlocal state=_G.JacobGladiatorCurseState\nif not p or not p.incombat then _G.JacobGladiatorCurseState=nil;return false end\nlocal party=TensorCore.getEntityGroupList('Party') or {}\nlocal spreads,stack,blue={},nil,nil\nlocal sd,kd=math.huge,math.huge\nfor _,e in pairs(party) do\n local b=TensorCore.getBuff(e,3290)\n if b and b.duration>0 then spreads[#spreads+1]=e;sd=math.min(sd,b.duration) end\n b=TensorCore.getBuff(e,3293)\n if b and b.duration>0 then stack=e;kd=b.duration end\n b=TensorCore.getBuff(e,3292)\n if b and b.duration>0 then blue=e end\nend\nlocal mode=sd<kd and 'spread' or stack and 'stack' or nil\nif not mode then\n if state and now-state.lastSeen>1 then _G.JacobGladiatorCurseState=nil end\n return false\nend\nif not state or now<state.started or now-state.lastSeen>2 then state={started=now,shown={}};_G.JacobGladiatorCurseState=state end\nstate.lastSeen=now\nif blue then state.blueID=blue.id end\nif now-state.started<.6 then return false end\n-- State belongs to the mechanic, not an OnUpdate queue instance or a rounded timer.\nif state.shown[mode] then\n if mode=='stack' and state.guidePending and now<state.guideUntil and state.blueID~=p.id and stack and stack.id~=p.id then\n  _G.JacobGladiatorCursePlan={mode=mode,remain=math.min(kd,state.guideUntil-now),stack=stack,blue=blue,player=p,state=state,guideOnly=true};return true\n end\n return false\nend\nlocal first=not state.announced\nlocal isBlue=blue and blue.id==p.id\nlocal current=mode=='spread' and 'Spread' or isBlue and 'Blue, stay out' or 'Stack'\nlocal message=current..' now'\nif first then\n local nextStep=mode=='spread' and stack and (isBlue and 'blue, stay out' or 'stack') or mode=='stack' and #spreads>0 and 'spread' or nil\n message=nextStep and (current..', then '..nextStep) or current\nend\n_G.JacobGladiatorCursePlan={mode=mode,remain=mode=='spread' and sd or kd,spreads=spreads,stack=stack,blue=blue,player=p,message=message,state=state}\nreturn true",
						name = "active",
						uuid = "aa4e0f97-f433-518b-b9fd-b468e5e5a416",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			name = "[Draw/Call] Gladiator - Curse Debuff Order",
			throttleTime = 250,
			timeout = 2,
			uuid = "e85eb320-9d8a-c6d4-89c0-17fbd2a53d8b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local w=_G.JacobGladiatorCells\nif not w or w.state.shown==w.phase then self.used=true;return end\nlocal first=not w.state.shown\nw.state.shown=w.phase\nfor _,id in ipairs(w.state.draws) do Argus.deleteTimedShape(id) end\nw.state.draws={}\nlocal ms=math.max(1,(w.deadline-GUI:GetTime())*1000)\nlocal d=TensorCore.getStaticDrawer(0xA133FF66,2)\nlocal solutions={}\nfor x=-50,-20,10 do for z=-286,-256,10 do\n local gold,silver=0,0\n for _,a in ipairs(w.beams) do\n  local dx,dz=x-a.x,z-a.z\n  local f=dx*math.sin(a.heading)+dz*math.cos(a.heading)\n  local r=dx*math.cos(a.heading)-dz*math.sin(a.heading)\n  if f>=0 and f<=60 and math.abs(r)<=5 then\n   if a.aoeID==30319 or a.aoeID==30641 then gold=gold+1 else silver=silver+1 end\n  end\n end\n if silver==w.gold and gold==w.silver then\n  solutions[#solutions+1]={x=x,y=w.player.pos.y,z=z}\n  if not w.afterLaser then\n   local shape=d:addTimedRect(ms,x,w.player.pos.y+.05,z-5,10,10,0,0,false,true)\n   if shape then w.state.draws[#w.state.draws+1]=shape end\n  else\n   -- Restrict the persistent laser-solution highlight to safe 5y checkerboard cells.\n   for dx=-2.5,2.5,5 do for dz=-2.5,2.5,5 do\n    local qx,qz=x+dx,z+dz;local safe=true\n    for _,a in ipairs(w.racks) do\n     local rx,rz=qx-a.x,qz-a.z\n     local f=rx*math.sin(a.heading)+rz*math.cos(a.heading)\n     local side=rx*math.cos(a.heading)-rz*math.sin(a.heading)\n     if f>=-2.5 and f<=42.5 and math.abs(side)<4.9 then safe=false;break end\n    end\n    if safe then\n     local shape=d:addTimedRect(ms,qx,w.player.pos.y+.06,qz-2.5,5,5,0,0,false,true)\n     if shape then w.state.draws[#w.state.draws+1]=shape end\n    end\n   end end\n  end\n end\nend end\nif not w.afterLaser and #solutions==1 and (w.gold==2 or w.silver==2) and not (w.gold==1 and w.silver==1) then\n local q=solutions[1];local p=w.player;local dist=TensorCore.getDistance2d(p.pos,q)\n if dist>1 then\n  local shape=d:addTimedArrow(ms,p.pos.x,p.pos.y+.05,p.pos.z,TensorCore.getHeadingToTarget(p.pos,q),math.max(.1,dist-1),.7,1,1.3,0,false)\n  if shape then w.state.draws[#w.state.draws+1]=shape end\n end\nend\nif first then AnyoneCore.Shotcall((w.gold>0 or w.silver>0) and 'Go to correct square' or 'Dodge lasers',true,4,false) end\nself.used=true",
						conditions = 
						{
							
							{
								"d39de9a7-3841-d40a-9eff-9243a8e7cc5c",
								true,
							},
							
							{
								"d86b27dc-88bc-a110-b1dc-c98a4df2852b",
								true,
							},
						},
						name = "[Draw/Call] Gladiator - Valid Laser Cells",
						uuid = "2a640832-352b-bf5f-9478-e41a5887aa68",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "d39de9a7-3841-d40a-9eff-9243a8e7cc5c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.incombat then _G.JacobGladiatorCellState=nil;return false end\nlocal now=GUI:GetTime()\nlocal beams,racks={},{}\nlocal laserEnd=0;local finalEnd=0;local firstRack=math.huge\nlocal resolved=_G.JacobGladiatorResolvedAOEs or {}\nfor _,a in ipairs(Argus.getCurrentAOEs()) do\n local id=a.aoeID\n if id==30319 or id==30320 or id==30641 or id==30642 or id==30308 or id==30630 then\n  local e=TensorCore.mGetEntity(a.entityID)\n  local hit=resolved[tostring(a.entityID)..':'..id]\n  if e and e.castinginfo.channelingid==id and (type(hit)~='number' or now-hit>3) then\n   local deadline=now+e.castinginfo.casttime-e.castinginfo.channeltime+.3\n   finalEnd=math.max(finalEnd,deadline)\n   if id==30308 or id==30630 then\n    racks[#racks+1]={aoe=a,deadline=deadline};firstRack=math.min(firstRack,deadline)\n   else beams[#beams+1]=a;laserEnd=math.max(laserEnd,deadline) end\n  end\n end\nend\nlocal state=_G.JacobGladiatorCellState\nif #beams>=8 then\n local ids={};for _,a in ipairs(beams) do ids[#ids+1]=tostring(a.entityID)..':'..a.aoeID end;table.sort(ids)\n local signature=table.concat(ids,',')\n if not state or now<state.started or now>state.finish+1 or state.signature~=signature then\n  if state then for _,id in ipairs(state.draws or {}) do Argus.deleteTimedShape(id) end end\n  local g=TensorCore.getBuff(p,3295);local s=TensorCore.getBuff(p,3296)\n  state={signature=signature,started=now,beams=beams,gold=g and g.stacks or 0,silver=s and s.stacks or 0,laserEnd=laserEnd,finish=math.max(finalEnd,laserEnd+3),draws={}}\n  _G.JacobGladiatorCellState=state\n end\nend\nif not state or now>state.finish or now-state.started<.5 then return false end\nlocal afterLaser=#beams<8 or now>=state.laserEnd\nlocal active={};local phase='cells';local deadline=state.laserEnd\nif afterLaser then\n if #racks==0 then return false end\n local keys={}\n for _,v in ipairs(racks) do\n  if v.deadline<=firstRack+.35 then active[#active+1]=v.aoe;keys[#keys+1]=tostring(v.aoe.entityID) end\n end\n table.sort(keys);phase='lanes:'..table.concat(keys,',');deadline=firstRack\nelse\n -- Stronger fill for the busy final five seconds; no per-frame timed redraws.\n if state.gold>0 or state.silver>0 or state.laserEnd-now<=5.5 then phase='cells-bright' end\nend\nstate.finish=math.max(state.finish,finalEnd)\nif state.shown==phase then return false end\n_G.JacobGladiatorCells={beams=state.beams,gold=state.gold,silver=state.silver,deadline=deadline,player=p,state=state,phase=phase,racks=active,afterLaser=afterLaser,bright=phase~='cells'}\nreturn true",
						name = "active",
						uuid = "d86b27dc-88bc-a110-b1dc-c98a4df2852b",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			name = "[Draw/Call] Gladiator - Valid Laser Cells",
			throttleTime = 250,
			timeout = 2,
			uuid = "2d49a005-a053-58ed-9ccd-4a3f02e1f474",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer()\nif not p then self.used=true;return end\nlocal q={x=-35,y=p.pos.y,z=-271}\nlocal d=TensorCore.getStaticDrawer(0xFF66FF99,2)\nlocal ms=(eventArgs.channelTimeMax+.3)*1000\nlocal dist=TensorCore.getDistance2d(p.pos,q)\nd:addTimedCircle(ms,q.x,q.y+.05,q.z,.5,0,false,true)\nif dist>1 then d:addTimedArrow(ms,p.pos.x,p.pos.y+.05,p.pos.z,TensorCore.getHeadingToTarget(p.pos,q),math.max(.1,dist-1),.8,1,1.4,0,false) end\nAnyoneCore.Shotcall('Stack middle',true,4,false)\nself.used=true",
						conditions = 
						{
							
							{
								"e2e6c0cf-b02c-c19f-bcce-b9247b57e468",
								true,
							},
							
							{
								"e1f978fd-86fa-d00c-823d-9514f4c6fe26",
								true,
							},
						},
						name = "[Draw/Call] Gladiator - Monument Regroup",
						uuid = "d411c5ec-4bf2-ac49-8118-82f06765b6f1",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "e2e6c0cf-b02c-c19f-bcce-b9247b57e468",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "cast",
						spellIDList = 
						{
							30310,
							30632,
						},
						uuid = "e1f978fd-86fa-d00c-823d-9514f4c6fe26",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			eventType = 3,
			name = "[Draw/Call] Gladiator - Monument Regroup",
			timeout = 2,
			uuid = "ce434a4b-dc6d-9a6c-b807-19c57d2dc0cd",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e then self.used=true;return end\nlocal ms=(eventArgs.channelTimeMax+.3)*1000\nTensorCore.getStaticDrawer(0x503333FF,2):addTimedCircle(ms,e.pos.x,e.pos.y+.05,e.pos.z,10,0,false,true)\nAnyoneCore.addWorldTextCountdown(ms,{x=e.pos.x,y=e.pos.y+1,z=e.pos.z},0xFFFFFFFF,true,1)\nself.used=true",
						conditions = 
						{
							
							{
								"542dd09e-b28b-1da7-95f6-8f4fb2c6872d",
								true,
							},
							
							{
								"9c3594a5-77f8-5144-818d-fa1c780d7e76",
								true,
							},
						},
						name = "[Draw/Timer] Gladiator - Sundered Remains",
						uuid = "5ee51d29-8021-2a05-94ca-f5add6c48101",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "542dd09e-b28b-1da7-95f6-8f4fb2c6872d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "cast",
						spellIDList = 
						{
							30312,
							30634,
						},
						uuid = "9c3594a5-77f8-5144-818d-fa1c780d7e76",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			eventType = 3,
			name = "[Draw/Timer] Gladiator - Sundered Remains",
			timeout = 2,
			uuid = "58b14932-a982-9eb7-a66f-7897815c2cef",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local w=_G.JacobGladiatorMonumentGoal\nif not w or w.state.shown==w.key then self.used=true;return end\nw.state.shown=w.key\nfor _,id in ipairs(w.state.draws or {}) do Argus.deleteTimedShape(id) end\nw.state.draws={}\nlocal p=TensorCore.mGetPlayer()\nif not p then self.used=true;return end\nlocal q=w.point\nlocal d=TensorCore.getStaticDrawer(0xFF66FF99,2)\nlocal ms=w.ms\nlocal dist=TensorCore.getDistance2d(p.pos,q)\nlocal circle=d:addTimedCircle(ms,q.x,q.y+.05,q.z,.5,0,false,true)\nif circle then w.state.draws[#w.state.draws+1]=circle end\nif dist>1 then local arrow=d:addTimedArrow(ms,p.pos.x,p.pos.y+.05,p.pos.z,TensorCore.getHeadingToTarget(p.pos,q),math.max(.1,dist-1),.8,1,1.4,0,false);if arrow then w.state.draws[#w.state.draws+1]=arrow end end\nAnyoneCore.Shotcall(w.call,true,4,false)\nself.used=true",
						conditions = 
						{
							
							{
								"97bf78ea-5167-8e54-8995-050385c4a71d",
								true,
							},
							
							{
								"ec9e2605-5a02-b3ed-baeb-38e04e8fcb52",
								true,
							},
						},
						name = "[Draw/Call] Gladiator - Monument Last AoE Sides",
						uuid = "6b2f17ab-8d1b-4715-ad40-b92caa3129a9",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "97bf78ea-5167-8e54-8995-050385c4a71d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.incombat then _G.JacobGladiatorMonumentState=nil;return false end\nlocal now=GUI:GetTime()\nlocal all={}\nfor _,a in ipairs(Argus.getCurrentAOEs()) do\n if a.aoeID==30312 or a.aoeID==30634 then\n  local e=TensorCore.mGetEntity(a.entityID)\n  if e then all[#all+1]={x=a.x,z=a.z,deadline=now+e.castinginfo.casttime-e.castinginfo.channeltime+.3} end\n end\nend\nlocal w=_G.JacobGladiatorMonumentState\nif not w or w.early or now>w.deadline+1 then\n if #all<9 then\n  if #all==0 then return false end\n  if not w then w={deadline=now+15,early=true};_G.JacobGladiatorMonumentState=w end\n  return false\n end\n local latest=0\n for _,a in ipairs(all) do latest=math.max(latest,a.deadline) end\n local last={}\n for _,a in ipairs(all) do if a.deadline>=latest-.35 then last[#last+1]=a end end\n if #last~=2 then return false end\n w={deadline=latest,last=last,draws=w and w.draws or {}};_G.JacobGladiatorMonumentState=w\nend\nif now>w.deadline then return false end\nif not w.readyAt then w.readyAt=now+.25;return false end\nif now<w.readyAt then return false end\nlocal j=p.job\nlocal north=j==19 or j==21 or j==32 or j==37 or j==20 or j==22 or j==30 or j==34 or j==39 or j==41\nlocal roleFile = GetLuaModsPath() .. [[TensorReactions\\Settings\\Sildihn.GladiatorRole.lua]]\nif _G.SildihnGladiatorTetherRole == nil then\n local saved = FileExists(roleFile) and FileLoad(roleFile)\n local role = type(saved) == \"table\" and saved.role\n _G.SildihnGladiatorTetherRole = (role == 2 or role == 3) and role or 1\nend\nlocal role = _G.SildihnGladiatorTetherRole\nif role ~= 1 then north = role == 2 end\nlocal late=w.deadline-now<=2.2\nlocal key=late and 'dodge' or 'last'\nif w.shown==key then return false end\nlocal target=w.last[1]\nfor _,a in ipairs(w.last) do if north and a.z<target.z or not north and a.z>target.z then target=a end end\nlocal best,score=nil,math.huge\nfor x=-53,-17,.5 do for z=-289,-253,.5 do\n if north and z<=-273 or not north and z>=-269 then\n  local safe=true\n  for _,a in ipairs(all) do\n   local isLast=a.deadline>=w.deadline-.35\n   if late or not isLast then\n    if (x-a.x)^2+(z-a.z)^2<10.7^2 then safe=false;break end\n   end\n  end\n  if safe then\n   local ref=late and {x=-35,z=-271} or target\n   local value=(x-ref.x)^2+(z-ref.z)^2\n   if not late then value=value+(north and z+289 or -253-z)*20 end\n   if value<score then best={x=x,y=p.pos.y,z=z};score=value end\n  end\n end\nend end\nif not best then return false end\n_G.JacobGladiatorMonumentGoal={state=w,key=key,point=best,ms=math.max(1,(w.deadline-now)*1000),call=late and 'Dodge in' or north and 'North, last AoE' or 'South, last AoE'}\nreturn true",
						name = "plan",
						uuid = "ec9e2605-5a02-b3ed-baeb-38e04e8fcb52",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			name = "[Draw/Call] Gladiator - Monument Last AoE Sides",
			throttleTime = 250,
			timeout = 2,
			uuid = "e9c416aa-cd16-53c2-862e-115855977a7a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local t=_G.JacobGladiatorRushDraws\nlocal key=tostring(eventArgs.entityID)..':'..eventArgs.spellID\n_G.JacobGladiatorResolvedAOEs=_G.JacobGladiatorResolvedAOEs or {}\n_G.JacobGladiatorResolvedAOEs[key]=GUI:GetTime()\nif t and t[key] then Argus.deleteTimedShape(t[key]);t[key]=nil end\nif eventArgs.spellID==30326 or eventArgs.spellID==30648 or eventArgs.spellID==30325 or eventArgs.spellID==30647 then\n for _,id in ipairs(_G.JacobGladiatorCurseGuideDraws or {}) do Argus.deleteTimedShape(id) end\n _G.JacobGladiatorCurseGuideDraws={}\nend\nself.used=true",
						conditions = 
						{
							
							{
								"7cfbee88-de32-5c40-b041-f3895d3880bf",
								true,
							},
						},
						name = "Delete matching Rush shape",
						uuid = "88109357-55b5-ff36-8a59-4b6539fa59ad",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "AOE resolved",
						spellIDList = 
						{
							30296,
							30297,
							30298,
							30299,
							30300,
							30618,
							30619,
							30620,
							30621,
							30622,
							30301,
							30302,
							30303,
							30304,
							30305,
							30306,
							30623,
							30624,
							30625,
							30626,
							30627,
							30628,
							30319,
							30320,
							30641,
							30642,
							30308,
							30630,
							30326,
							30648,
							30325,
							30647,
						},
						uuid = "7cfbee88-de32-5c40-b041-f3895d3880bf",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			eventType = 2,
			name = "[State] Gladiator - Clear Resolved Rush Draw",
			timeout = 1,
			uuid = "85d13e07-d1e2-95fe-bc65-33ca509515c5",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local w=_G.JacobGladiatorTowerPlan\nif not w then self.used=true;return end\nif w.preCall then\n if not w.state.precalled then AnyoneCore.Shotcall(w.spread and 'Spread soon' or 'Soak tower soon',true,2,false);w.state.precalled=true end\n self.used=true;return\nend\nif w.state.shown==w.wave then self.used=true;return end\nw.state.shown=w.wave\nfor _,id in ipairs(w.state.draws) do Argus.deleteTimedShape(id) end\nw.state.draws={}\nlocal p=w.player\nif w.spread then w.ms=math.max(1,w.ms-800) end\nif w.spread then\n AnyoneCore.addTimedWorldTextOnEnt(w.ms,'Spread',p.id,0xFF9999FF,true,.9,2)\n local shape=TensorCore.getStaticDrawer(0x503333FF,2):addTimedCircleOnEnt(w.ms,p.id,15,0,false,true)\n if shape then w.state.draws[#w.state.draws+1]=shape end\n AnyoneCore.addWorldTextCountdown(w.ms,setmetatable({entityID=p.id},{__index=function(t,k) local e=TensorCore.mGetEntity(t.entityID);if not e then return 0 end;if k=='x' then return e.pos.x elseif k=='y' then return e.pos.y+1 elseif k=='z' then return e.pos.z end end}),0xFFFFFFFF,true,1)\n local q=w.spreadGoal\n if q then\n  local dist=TensorCore.getDistance2d(p.pos,q)\n  if dist>1 then local arrow=TensorCore.getStaticDrawer(0xFF66FF99,2):addTimedArrow(w.ms,p.pos.x,p.pos.y+.05,p.pos.z,TensorCore.getHeadingToTarget(p.pos,q),math.max(.1,dist-1),.8,1,1.4,0,false);if arrow then w.state.draws[#w.state.draws+1]=arrow end end\n end\n AnyoneCore.Shotcall('Spread now, avoid towers',true,4,false)\nelse\n local q=w.goal;local d=TensorCore.getStaticDrawer(0x5033FF66,2)\n local assignment=_G.JacobGladiatorMonumentAssignment\n if assignment then\n  for id,record in pairs(assignment.records) do\n   if record.order~=w.wave then\n    local marker=d:addTimedCircleOnEnt(w.ms,id,.8,0,false,true)\n    if marker then w.state.draws[#w.state.draws+1]=marker end\n   end\n  end\n end\n local shape=d:addTimedCircle(w.ms,q.x,q.y+.05,q.z,3,0,false,true)\n if shape then w.state.draws[#w.state.draws+1]=shape end\n local dist=TensorCore.getDistance2d(p.pos,q)\n if dist>1 then local arrow=d:addTimedArrow(w.ms,p.pos.x,p.pos.y+.05,p.pos.z,TensorCore.getHeadingToTarget(p.pos,q),math.max(.1,dist-1),.8,1,1.4,0,false);if arrow then w.state.draws[#w.state.draws+1]=arrow end end\n AnyoneCore.Shotcall('Soak tower now',true,4,false)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"85bb0948-21b6-f9c8-8afe-00aefe2d5000",
								true,
							},
							
							{
								"440cf5ab-3b4a-86c7-92e9-5439af4df28d",
								true,
							},
						},
						name = "[Draw/Call] Gladiator - Monument Tower Waves",
						uuid = "ba04ccb1-e1fb-7196-a2d2-0ab048e685fe",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "85bb0948-21b6-f9c8-8afe-00aefe2d5000",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.incombat then _G.JacobGladiatorTowerState=nil;return false end\nlocal first=TensorCore.getBuff(p,3004);local second=TensorCore.getBuff(p,3005)\nif not first and not second then return false end\nlocal now=GUI:GetTime();local towers={};local earliest=math.huge;local latest=0\nlocal assignment=_G.JacobGladiatorMonumentAssignment\nif not assignment or now<assignment.time or now-assignment.time>60 then\n local tank,healer,melee,ranged\n local records={}\n for _,e in pairs(TensorCore.getEntityGroupList('Party') or {}) do\n  local one=TensorCore.getBuff(e,3004);local two=TensorCore.getBuff(e,3005)\n  if one or two then\n   local v={entity=e,order=one and 1 or 2};records[e.id]=v\n   local j=e.job\n   if j==19 or j==21 or j==32 or j==37 then tank=v\n   elseif j==24 or j==28 or j==33 or j==40 then healer=v\n   elseif j==20 or j==22 or j==30 or j==34 or j==39 or j==41 then melee=v\n   else ranged=v end\n  end\n end\n if not tank or not healer or not melee or not ranged then return false end\n local monument=_G.JacobGladiatorMonumentState\n if not monument or not monument.last or #monument.last~=2 then return false end\n local n=monument.last[1];local south=monument.last[2]\n if n.z>south.z then n,south=south,n end\n -- Cardinal final corners need deterministic quadrant tie-breaking for E/W towers.\n n={x=math.abs(n.x+35)<1 and -25 or n.x,z=n.z}\n south={x=math.abs(south.x+35)<1 and -45 or south.x,z=south.z}\n tank.anchor=n;healer.anchor=south\n melee.anchor=melee.order==tank.order and south or n\n ranged.anchor=ranged.order==healer.order and n or south\n assignment={records=records,time=now};_G.JacobGladiatorMonumentAssignment=assignment\nend\nlocal mine=assignment.records[p.id]\nif not mine then return false end\nfor _,a in ipairs(Argus.getCurrentAOEs()) do\n if a.aoeID==30314 or a.aoeID==30636 then\n  local e=TensorCore.mGetEntity(a.entityID)\n  if e and e.castinginfo.channelingid==a.aoeID then\n   local deadline=now+e.castinginfo.casttime-e.castinginfo.channeltime+.3\n   towers[#towers+1]={entity=e,x=a.x,y=a.y,z=a.z,deadline=deadline}\n   earliest=math.min(earliest,deadline);latest=math.max(latest,deadline)\n  end\n end\nend\nif #towers<2 then return false end\nlocal w=_G.JacobGladiatorTowerState\nif not w or now>w.finish+1 or now<w.started then\n if #towers<4 then return false end\n w={started=now,first=earliest,finish=latest,draws={}};_G.JacobGladiatorTowerState=w\nend\nlocal wave=now>w.first+.2 and 2 or 1\nif w.shown==wave then\n if wave==1 and not w.precalled and now>=w.first-1 and now<w.first then\n  _G.JacobGladiatorTowerPlan={state=w,preCall=true,spread=mine.order==2};return true\n end\n return false\nend\nlocal spread=wave==mine.order\nlocal active={}\nfor _,t in ipairs(towers) do if t.deadline<=earliest+.4 then active[#active+1]=t end end\nif #active~=2 then return false end\nlocal goal=active[1];local best=math.huge\nfor _,t in ipairs(active) do\n local dist=(t.x-mine.anchor.x)^2+(t.z-mine.anchor.z)^2\n if dist<best then goal=t;best=dist end\nend\nlocal spreadGoal\nif spread then\n local choices={{x=-35,z=-289},{x=-17,z=-271},{x=-35,z=-253},{x=-53,z=-271}}\n best=math.huge\n for _,q in ipairs(choices) do\n  local clear=true\n  for _,t in ipairs(active) do if (q.x-t.x)^2+(q.z-t.z)^2<18^2 then clear=false end end\n  if clear then\n   local distance=(q.x-mine.anchor.x)^2+(q.z-mine.anchor.z)^2\n   if distance<best then best=distance;spreadGoal={x=q.x,y=p.pos.y,z=q.z} end\n  end\n end\nend\n_G.JacobGladiatorTowerPlan={state=w,wave=wave,spread=spread,goal=goal,spreadGoal=spreadGoal,player=p,ms=math.max(1,(earliest-now)*1000)}\nreturn true",
						name = "plan",
						uuid = "440cf5ab-3b4a-86c7-92e9-5439af4df28d",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			name = "[Draw/Call] Gladiator - Monument Tower Waves",
			throttleTime = 250,
			timeout = 2,
			uuid = "4a2b0c55-5fe3-4dca-bfd8-4eecc4cf37ed",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "AnyoneCore.Shotcall('Tankbuster',true,5,false)\nlocal e=TensorCore.mGetEntity(eventArgs.targetID)\nif e then AnyoneCore.addWorldTextCountdown((eventArgs.channelTimeMax+.3)*1000,{x=e.pos.x,y=e.pos.y+1,z=e.pos.z},0xFFFFFFFF,true,1) end\nself.used=true",
						conditions = 
						{
							
							{
								"8feb5210-7d1d-6a64-a218-c29c4cbf6aa6",
								true,
							},
							
							{
								"f4b2a847-06e4-4f37-a4cc-05493e4b00df",
								true,
							},
							
							{
								"89ad6ac0-1c31-e623-91ba-e221ac74fc13",
								true,
							},
						},
						name = "[Alert/Timer] Gladiator - Mighty Smite",
						uuid = "46817580-4ff3-a5c8-b365-bd2cf45a39ba",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "8feb5210-7d1d-6a64-a218-c29c4cbf6aa6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "cast",
						spellIDList = 
						{
							30322,
							30644,
						},
						uuid = "f4b2a847-06e4-4f37-a4cc-05493e4b00df",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							19,
							21,
							32,
							37,
							24,
							28,
							33,
							40,
						},
						name = "roles",
						uuid = "89ad6ac0-1c31-e623-91ba-e221ac74fc13",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			eventType = 3,
			name = "[Alert/Timer] Gladiator - Mighty Smite",
			timeout = 2,
			uuid = "c9f4a513-c516-aa4b-97f6-f908d4e80ed9",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "AnyoneCore.Shotcall('Raidwide',true,5,false)\nself.used=true",
						conditions = 
						{
							
							{
								"97166897-08ee-fff1-94a4-8b92c109304a",
								true,
							},
							
							{
								"1d09432f-a0ec-9ced-945c-e76f68d62d31",
								true,
							},
						},
						name = "[Call] Gladiator - Flash of Steel",
						uuid = "07d3a077-bdf3-4fa0-8605-fca20f088988",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "97166897-08ee-fff1-94a4-8b92c109304a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "cast",
						spellIDList = 
						{
							30321,
							30643,
						},
						uuid = "1d09432f-a0ec-9ced-945c-e76f68d62d31",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			eventType = 3,
			name = "[Call] Gladiator - Flash of Steel",
			timeout = 2,
			uuid = "47fbc8ff-894b-1dd1-8222-d0c537686067",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "AnyoneCore.Shotcall('Out, then in',true,4,false)\nself.used=true",
						conditions = 
						{
							
							{
								"d4535e9b-fe53-5678-8bff-99a2bb88c75f",
								true,
							},
							
							{
								"ecfd119a-f204-b19c-8ae6-e3fbd65f7334",
								true,
							},
						},
						name = "[Call] Gladiator - Ring Out then In",
						uuid = "dc7065d3-026c-34df-b788-40bd06a29377",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "d4535e9b-fe53-5678-8bff-99a2bb88c75f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "cast",
						spellIDList = 
						{
							30301,
							30302,
							30303,
							30623,
							30624,
							30625,
						},
						uuid = "ecfd119a-f204-b19c-8ae6-e3fbd65f7334",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			eventType = 3,
			name = "[Call] Gladiator - Ring Out then In",
			timeout = 2,
			uuid = "a798ea6c-1266-08f7-99cf-8b4b99afc005",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "AnyoneCore.Shotcall('In',true,2,false)\nself.used=true",
						conditions = 
						{
							
							{
								"260a1b9e-02db-409e-89ff-55ba792c61e6",
								true,
							},
							
							{
								"918ab24f-5499-e561-a551-f81be60c52c1",
								true,
							},
						},
						name = "[Call] Gladiator - Ring In Now",
						uuid = "db3cd741-5e35-17fc-8f78-81ed4299c968",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "260a1b9e-02db-409e-89ff-55ba792c61e6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "cast",
						spellIDList = 
						{
							30301,
							30302,
							30303,
							30623,
							30624,
							30625,
						},
						uuid = "918ab24f-5499-e561-a551-f81be60c52c1",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			eventType = 2,
			name = "[Call] Gladiator - Ring In Now",
			timeout = 2,
			uuid = "065d220f-7354-a599-9325-100b68aba0f7",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer()\nlocal target=TensorCore.mGetEntity(eventArgs.targetID)\nif not p or not target then self.used=true;return end\nlocal boss\nfor _,e in pairs(TensorCore.getEntityGroupList('ContentID',{contentid=11387}) or {}) do\n if e.incombat and Argus.getEntityModel(e)~=9020 then boss=e;break end\nend\nif not boss then self.used=true;return end\nlocal d=TensorCore.getStaticDrawer(0x5033FF66,2)\nd:addTimedRectOnEnt(5500,boss.id,60,8,target.id,0,true,false,true,0,false)\nd:addTimedCircleOnEnt(5500,target.id,.8,0,false,true)\nAnyoneCore.addTimedWorldTextOnEnt(5500,'Stack',target.id,0xFF99FF99,true,.9,2)\nAnyoneCore.addWorldTextCountdown(5500,setmetatable({entityID=target.id},{__index=function(t,k) local e=TensorCore.mGetEntity(t.entityID);if not e then return 0 end;if k=='x' then return e.pos.x elseif k=='y' then return e.pos.y+1 elseif k=='z' then return e.pos.z end end}),0xFFFFFFFF,true,1)\nlocal tank=p.job==19 or p.job==21 or p.job==32 or p.job==37\nlocal dist=TensorCore.getDistance2d(boss.pos,target.pos)\nif dist>1 then\n local ratio=(tank and 2 or math.max(3,dist-2))/dist\n local goal={x=boss.pos.x+(target.pos.x-boss.pos.x)*ratio,y=p.pos.y,z=boss.pos.z+(target.pos.z-boss.pos.z)*ratio}\n local length=TensorCore.getDistance2d(p.pos,goal)\n if p.id~=target.id and length>1 then d:addTimedArrow(5500,p.pos.x,p.pos.y+.05,p.pos.z,TensorCore.getHeadingToTarget(p.pos,goal),math.max(.1,length-1),.8,1,1.4,0,false) end\nend\nif tank then AnyoneCore.Shotcall('Tank in front',true,4,false)\nelseif p.id==target.id then AnyoneCore.Shotcall('Line stack on you',true,4,false) end\nself.used=true",
						conditions = 
						{
							
							{
								"0606b72f-e261-480e-b415-95eadee4cbac",
								true,
							},
							
							{
								"5766e432-1853-a262-ab17-4a244bb13575",
								true,
							},
							
							{
								"6cbb9c0e-6755-cc34-b45f-6abbed44397b",
								true,
							},
						},
						name = "[Draw] Gladiator - Passion Line Stack",
						uuid = "c10c5a6f-4b9c-c83f-a772-030298609db1",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "0606b72f-e261-480e-b415-95eadee4cbac",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "cast",
						spellIDList = 
						{
							26708,
						},
						uuid = "5766e432-1853-a262-ab17-4a244bb13575",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=TensorCore.mGetEntity(eventArgs.entityID)\nreturn s~=nil and s.contentid==11387",
						name = "boss",
						uuid = "6cbb9c0e-6755-cc34-b45f-6abbed44397b",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			eventType = 2,
			name = "[Draw] Gladiator - Passion Line Stack",
			timeout = 2,
			uuid = "1b3261a9-388c-acc9-9085-bd1a0a48d702",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local w=_G.JacobMonumentTetherReminder\nif w and not w.called then w.called=true;AnyoneCore.Shotcall('Break tether',true,4,false) end\nself.used=true",
						conditions = 
						{
							
							{
								"94c973b3-392f-b861-b518-cdb3481aa24a",
								true,
							},
							
							{
								"5edc7c45-6a72-2d60-827d-e1a310bb13aa",
								true,
							},
						},
						name = "[Call] Gladiator - Break Remaining Tether",
						uuid = "c28e3bd1-142e-32f6-8849-9374c4d6be0c",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "94c973b3-392f-b861-b518-cdb3481aa24a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.incombat or not TensorCore.hasBuff(p,3294) then _G.JacobMonumentTetherReminder=nil;return false end\nlocal connected=false\nfor _,t in ipairs(Argus.getTethersOnEnt(p.id)) do\n local e=TensorCore.mGetEntity(t.partnerid)\n if e and e.contentid==0 then connected=true;break end\nend\nif not connected then return false end\nlocal now=GUI:GetTime();local w=_G.JacobMonumentTetherReminder\nif not w or now<w.start then w={start=now};_G.JacobMonumentTetherReminder=w end\nreturn not w.called and now-w.start>=2",
						name = "connected",
						uuid = "5edc7c45-6a72-2d60-827d-e1a310bb13aa",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			name = "[Call] Gladiator - Break Remaining Tether",
			throttleTime = 500,
			timeout = 2,
			uuid = "d1413901-e486-aef2-aa31-fafca06a6725",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						actionID = 7560,
						conditions = 
						{
							
							{
								"07973cd7-0176-c837-ae95-952af49c1889",
								true,
							},
							
							{
								"0455ffdf-4ef0-1227-88e0-eafcf11d616e",
								true,
							},
							
							{
								"3ad61db7-36b4-ff2e-88fb-61d8c0452bcd",
								true,
							},
							
							{
								"961a3171-e09f-eb95-9676-a1972f5316b9",
								true,
							},
							
							{
								"e2fd219b-113b-809a-97ee-d6f60871fa61",
								true,
							},
							
							{
								"7dc90eed-71fd-3cbc-affe-78d4794f56ae",
								true,
							},
							
							{
								"325a28ee-99ad-03fc-b20a-d4dc36b14737",
								true,
							},
						},
						targetType = "Event Entity",
						uuid = "73f206ab-4522-9b3b-9c57-753d58019b35",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
						},
						name = "Criterion only",
						uuid = "07973cd7-0176-c837-ae95-952af49c1889",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "raidwides",
						spellIDList = 
						{
							30321,
						},
						uuid = "0455ffdf-4ef0-1227-88e0-eafcf11d616e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "combat",
						uuid = "3ad61db7-36b4-ff2e-88fb-61d8c0452bcd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or e.castinginfo.channelingid~=eventArgs.spellID then return false end\nlocal remain=e.castinginfo.casttime-e.castinginfo.channeltime\nreturn remain>0 and remain<=1.75",
						name = "window",
						uuid = "961a3171-e09f-eb95-9676-a1972f5316b9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							25,
							27,
							35,
							42,
						},
						name = "jobs",
						uuid = "e2fd219b-113b-809a-97ee-d6f60871fa61",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionID = 7560,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "ready",
						uuid = "7dc90eed-71fd-3cbc-affe-78d4794f56ae",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e then return false end\nlocal b=TensorCore.getBuff(e,1203)\nreturn not b or b.duration<e.castinginfo.casttime-e.castinginfo.channeltime+.3",
						name = "needed",
						uuid = "325a28ee-99ad-03fc-b20a-d4dc36b14737",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			eventType = 3,
			name = "[Mit] Gladiator Flash of Steel - Caster Addle",
			uuid = "64c9b61e-aeca-716d-8b3e-96489d315eb4",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						actionID = 7405,
						conditions = 
						{
							
							{
								"68e92496-9ebf-106d-b1a4-dc9577c386de",
								true,
							},
							
							{
								"fb746f5f-94e9-2a31-b6eb-2888d29dc77b",
								true,
							},
							
							{
								"f6445811-5828-be8d-b1a5-1d6bf6ef9a36",
								true,
							},
							
							{
								"8d057d98-f550-ddcb-aaa9-0fe346da9f70",
								true,
							},
							
							{
								"fc90ca32-940a-cf32-bad8-adfba111d08b",
								true,
							},
							
							{
								"c5037740-d52b-90e6-9815-8906a94ebbcf",
								true,
							},
							
							{
								"f1bad7a5-c4df-76ea-a5a7-87b147e17666",
								true,
							},
						},
						uuid = "5164040b-d1e3-df62-98af-36159daa4396",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "maps",
						uuid = "68e92496-9ebf-106d-b1a4-dc9577c386de",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "raidwides",
						spellIDList = 
						{
							30321,
							30643,
						},
						uuid = "fb746f5f-94e9-2a31-b6eb-2888d29dc77b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "combat",
						uuid = "f6445811-5828-be8d-b1a5-1d6bf6ef9a36",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or e.castinginfo.channelingid~=eventArgs.spellID then return false end\nlocal remain=e.castinginfo.casttime-e.castinginfo.channeltime\nreturn remain>0 and remain<=1.75",
						name = "window",
						uuid = "8d057d98-f550-ddcb-aaa9-0fe346da9f70",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							23,
						},
						name = "jobs",
						uuid = "fc90ca32-940a-cf32-bad8-adfba111d08b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionID = 7405,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "ready",
						uuid = "c5037740-d52b-90e6-9815-8906a94ebbcf",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not p or not e or TensorCore.getDistance2d(p.pos,e.pos)>30+e.hitradius then return false end\nlocal remain=e.castinginfo.casttime-e.castinginfo.channeltime+.3\nfor _,id in ipairs({1826,1934,1951}) do\n local b=TensorCore.getBuff(p,id)\n if b and b.duration>=remain then return false end\nend\nreturn true",
						name = "needed",
						uuid = "f1bad7a5-c4df-76ea-a5a7-87b147e17666",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			eventType = 3,
			name = "[Mit] Gladiator Flash of Steel - BRD Troubadour",
			uuid = "a8a1e469-119b-3229-a741-5913d79f03ac",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						actionID = 16889,
						conditions = 
						{
							
							{
								"3273218c-113a-0240-8bee-da9837681647",
								true,
							},
							
							{
								"51f75876-37a5-aa86-83a3-46a1b84082bd",
								true,
							},
							
							{
								"44abb60a-8f36-901a-ad48-63926f433068",
								true,
							},
							
							{
								"11c711a4-9c27-b5a2-b2e0-e38fe85d1479",
								true,
							},
							
							{
								"8b90d6f9-499e-abba-925a-00e7028c31af",
								true,
							},
							
							{
								"c785ecfa-9d3e-8d09-bc1c-26899a38d46a",
								true,
							},
							
							{
								"37767655-5eb1-6c80-9272-86102d059c94",
								true,
							},
						},
						uuid = "b7ab16f1-bc00-0f8d-a018-821e4e8cf0eb",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "maps",
						uuid = "3273218c-113a-0240-8bee-da9837681647",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "raidwides",
						spellIDList = 
						{
							30321,
							30643,
						},
						uuid = "51f75876-37a5-aa86-83a3-46a1b84082bd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "combat",
						uuid = "44abb60a-8f36-901a-ad48-63926f433068",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or e.castinginfo.channelingid~=eventArgs.spellID then return false end\nlocal remain=e.castinginfo.casttime-e.castinginfo.channeltime\nreturn remain>0 and remain<=1.75",
						name = "window",
						uuid = "11c711a4-9c27-b5a2-b2e0-e38fe85d1479",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							31,
						},
						name = "jobs",
						uuid = "8b90d6f9-499e-abba-925a-00e7028c31af",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionID = 16889,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "ready",
						uuid = "c785ecfa-9d3e-8d09-bc1c-26899a38d46a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not p or not e or TensorCore.getDistance2d(p.pos,e.pos)>30+e.hitradius then return false end\nlocal remain=e.castinginfo.casttime-e.castinginfo.channeltime+.3\nfor _,id in ipairs({1826,1934,1951}) do\n local b=TensorCore.getBuff(p,id)\n if b and b.duration>=remain then return false end\nend\nreturn true",
						name = "needed",
						uuid = "37767655-5eb1-6c80-9272-86102d059c94",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			eventType = 3,
			name = "[Mit] Gladiator Flash of Steel - MCH Tactician",
			uuid = "127054c1-0297-78ad-a83b-53d67cec3e5f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=_G.JacobGladiatorCurseState\nif s and not s.moveCalled then s.moveCalled=true;AnyoneCore.Shotcall('Move',true,3,false) end\nself.used=true",
						conditions = 
						{
							
							{
								"f7136da0-eaea-5430-b94a-d560cea59296",
								true,
							},
							
							{
								"09b2f692-7c5b-c6f1-bde7-ef57fef858c4",
								true,
							},
							
							{
								"8b59e1f0-6b55-1013-b3bc-626524048806",
								true,
							},
						},
						name = "[Call] Gladiator - Leave Blue Puddle",
						uuid = "d2e172e2-16f0-5648-a6eb-14c6b903e11f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "f7136da0-eaea-5430-b94a-d560cea59296",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "cast",
						spellIDList = 
						{
							30327,
							30649,
						},
						uuid = "09b2f692-7c5b-c6f1-bde7-ef57fef858c4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal s=_G.JacobGladiatorCurseState\nreturn p~=nil and s~=nil and s.blueID==p.id and not s.moveCalled",
						name = "blue",
						uuid = "8b59e1f0-6b55-1013-b3bc-626524048806",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			eventType = 2,
			name = "[Call] Gladiator - Leave Blue Puddle",
			timeout = 2,
			uuid = "8eb6345e-2920-727f-bdba-e9d9381a2348",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local w=_G.JacobGladiatorRushGuidePlan\nif not w then self.used=true;return end\nfor _,id in ipairs(w.state.draws) do Argus.deleteTimedShape(id) end\nw.state.draws={}\nif w.clear then _G.JacobGladiatorRushGuide=nil;self.used=true;return end\nw.state.key=w.key\nlocal p,q=w.player,w.point\nlocal d=TensorCore.getStaticDrawer(0xFF66FF99,2)\nlocal shape=d:addTimedCircle(w.ms,q.x,q.y+.05,q.z,.7,0,false,true)\nif shape then w.state.draws[#w.state.draws+1]=shape end\nlocal dist=TensorCore.getDistance2d(p.pos,q)\nif dist>1 then\n shape=d:addTimedArrow(w.ms,p.pos.x,p.pos.y+.05,p.pos.z,TensorCore.getHeadingToTarget(p.pos,q),math.max(.1,dist-1),.7,1,1.3,0,false)\n if shape then w.state.draws[#w.state.draws+1]=shape end\nend\nif w.state.callStep~=w.step then\n AnyoneCore.Shotcall(w.step=='first' and 'Dodge here, then cross' or 'Cross now',true,4,false)\n w.state.callStep=w.step\nend\nself.used=true",
						conditions = 
						{
							
							{
								"53c74479-6c2d-cbcf-b46c-e9ae9d9d49b5",
								true,
							},
							
							{
								"6e574f3a-c42b-4914-803b-f2283c78464b",
								true,
							},
						},
						name = "[Guide] Gladiator - Rush Safe Spot",
						uuid = "d4c10ece-ee12-5173-be34-8b069dd5fa65",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "53c74479-6c2d-cbcf-b46c-e9ae9d9d49b5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal state=_G.JacobGladiatorRushGuide\nif not p or not p.incombat then\n if state then _G.JacobGladiatorRushGuidePlan={clear=true,state=state};return true end\n _G.JacobGladiatorResolvedAOEs=nil;return false\nend\nlocal front,back,lanes={},{},{}\nlocal resolved=_G.JacobGladiatorResolvedAOEs or {}\nlocal now=GUI:GetTime()\nfor _,a in ipairs(Argus.getCurrentAOEs()) do\n local id=a.aoeID\n local e=TensorCore.mGetEntity(a.entityID)\n local hit=resolved[tostring(a.entityID)..':'..id]\n if e and e.castinginfo.channelingid==id and (type(hit)~='number' or now-hit>3) then\n  if id==30299 or id==30621 then front[#front+1]=a\n  elseif id==30300 or id==30622 then back[#back+1]=a\n  elseif id>=30296 and id<=30298 or id>=30618 and id<=30620 then lanes[#lanes+1]=a end\n end\nend\nlocal aoes,step\nif #front==2 then aoes=front;step='first'\nelseif #front==0 and #back==2 then aoes=back;step='second'\nelse\n if #front==0 and #back==0 and state then _G.JacobGladiatorRushGuidePlan={clear=true,state=state};return true end\n return false\nend\nlocal keys={}\nlocal deadline=math.huge\nfor _,a in ipairs(aoes) do\n keys[#keys+1]=string.format('%s:%.1f:%.1f:%.2f',a.entityID,a.x,a.z,a.heading)\n local e=TensorCore.mGetEntity(a.entityID)\n if not e or e.castinginfo.channelingid~=a.aoeID then return false end\n deadline=math.min(deadline,now+e.castinginfo.casttime-e.castinginfo.channeltime+.3)\nend\ntable.sort(keys)\nlocal key=step..':'..table.concat(keys,',')\nif state and step=='first' and state.callStep=='second' then\n for _,id in ipairs(state.draws) do Argus.deleteTimedShape(id) end\n state={draws={}};_G.JacobGladiatorRushGuide=state\nend\nif not state then state={draws={}};_G.JacobGladiatorRushGuide=state end\nif state.key==key then return false end\nif state.pending~=key then state.pending=key;state.ready=now+.5;return false end\nif now<state.ready or deadline<=now then return false end\nlocal best,score=nil,math.huge\nfor x=-53,-17,.5 do for z=-289,-253,.5 do\n local safe=true\n for _,a in ipairs(aoes) do\n  local forward=(x-a.x)*math.sin(a.heading)+(z-a.z)*math.cos(a.heading)\n  if forward> -1.5 then safe=false;break end\n end\n\n if safe then\n  -- Use the predicted AoE half-planes, never the mirage actor positions.\n  -- Start close to BOTH cleave edges so crossing their junction is a short move.\n  local value\n  if step=='first' then\n   value=0\n   for _,a in ipairs(aoes) do\n    local forward=(x-a.x)*math.sin(a.heading)+(z-a.z)*math.cos(a.heading)\n    value=value+(forward+1.5)^2\n   end\n   value=value+.001*((x-p.pos.x)^2+(z-p.pos.z)^2)\n  else\n   value=(x-p.pos.x)^2+(z-p.pos.z)^2\n  end\n  if value<score then score=value;best={x=x,y=p.pos.y,z=z} end\n end\nend end\nif not best then return false end\n_G.JacobGladiatorRushGuidePlan={state=state,key=key,point=best,ms=math.max(1,(deadline-now)*1000),step=step,player=p}\nreturn true",
						name = "cleave pair",
						uuid = "6e574f3a-c42b-4914-803b-f2283c78464b",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			name = "[Guide] Gladiator - Rush Safe Spot",
			throttleTime = 250,
			timeout = 2,
			uuid = "d89baa25-f343-016d-9f79-f037f2310111",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer()\nif not p then self.used=true;return end\nfor _,t in ipairs(Argus.getTethersOnEnt(p.id)) do\n local e=TensorCore.mGetEntity(t.partnerid)\n if e and e.id~=p.id and TensorCore.getBuff(e,3294) then\n  TensorCore.getStaticDrawer(0xFFFFCC77,3):addCircle(e.pos.x,e.pos.y+.1,e.pos.z,.9,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"acb5401a-3ef3-e4cf-825c-44151c700bd8",
								true,
							},
							
							{
								"8957ff7f-63c6-c5d6-aec0-3fcf8074b9d3",
								true,
							},
						},
						name = "[Draw] Gladiator - Tether Partner",
						uuid = "ccc515fd-8b6a-7731-a3c1-43b2a224df8d",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "acb5401a-3ef3-e4cf-825c-44151c700bd8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer();return p and p.incombat and TensorCore.getBuff(p,3294)~=nil",
						name = "Chains active",
						uuid = "8957ff7f-63c6-c5d6-aec0-3fcf8074b9d3",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			eventType = 13,
			name = "[Draw] Gladiator - Tether Partner",
			timeout = 2,
			uuid = "9e77f0d1-cc77-16da-a95d-596ec393a5a7",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "ACR",
						conditions = 
						{
							
							{
								"eb89ff8a-2a73-16e3-9711-6308b53bcbba",
								true,
							},
							
							{
								"24082f7c-2a02-d18f-a0e6-ac2e1721d9fe",
								true,
							},
							
							{
								"3e699ee6-7ef0-b5d2-97d2-c93b186a2f97",
								true,
							},
							
							{
								"ff305acc-b759-94f3-b00b-431bc7320b67",
								true,
							},
							
							{
								"f60a0a71-8394-b4b8-b8d1-d2110e32e278",
								true,
							},
						},
						gVar = "ACR_TensorNuke4_Hotbar_Addle",
						name = "Request Addle",
						uuid = "f1c7158f-ddaa-7085-ad99-1417c3d2355a",
						variableTogglesType = 2,
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1076,
						},
						name = "Criterion Savage",
						uuid = "eb89ff8a-2a73-16e3-9711-6308b53bcbba",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Savage Ring of Might",
						spellIDList = 
						{
							30623,
							30624,
							30625,
						},
						uuid = "24082f7c-2a02-d18f-a0e6-ac2e1721d9fe",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator",
						uuid = "3e699ee6-7ef0-b5d2-97d2-c93b186a2f97",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							25,
							27,
							35,
							42,
						},
						name = "Caster jobs",
						uuid = "ff305acc-b759-94f3-b00b-431bc7320b67",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local boss = TensorCore.mGetEntity(eventArgs.entityID)\nlocal target = TensorCore.mGetTarget()\nif not boss or not target or target.id ~= boss.id\n    or boss.castinginfo.channelingid ~= eventArgs.spellID then return false end\nlocal remaining = boss.castinginfo.casttime - boss.castinginfo.channeltime\nreturn remaining > 0.3 and remaining <= 3",
						name = "Late Ring cast on selected boss",
						uuid = "f60a0a71-8394-b4b8-b8d1-d2110e32e278",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			eventType = 3,
			name = "[Mit] Gladiator Savage Thunderous Echo - Caster Addle",
			timeout = 11,
			uuid = "aeeb7b14-1a63-6c12-b0e4-fd2e60e701be",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "ACR",
						conditions = 
						{
							
							{
								"e26912b2-8c3e-c615-8143-9f0c2115be8f",
								true,
							},
							
							{
								"c21a75d8-1775-9d4c-a7ba-f37887a1d10e",
								true,
							},
							
							{
								"788e899b-f8ca-f170-8e7c-50801871ba11",
								true,
							},
							
							{
								"7d29d011-193f-fbee-8a59-1d3519c85c56",
								true,
							},
							
							{
								"b26c0308-3118-0894-92b1-941493e4e7c6",
								true,
							},
						},
						gVar = "ACR_TensorNuke4_Hotbar_Manaward",
						name = "Request Manaward",
						uuid = "23152d86-e54b-d6c8-9d4a-2405f54cf400",
						variableTogglesType = 2,
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1076,
						},
						name = "Criterion Savage",
						uuid = "e26912b2-8c3e-c615-8143-9f0c2115be8f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Savage Ring of Might",
						spellIDList = 
						{
							30623,
							30624,
							30625,
						},
						uuid = "c21a75d8-1775-9d4c-a7ba-f37887a1d10e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator",
						uuid = "788e899b-f8ca-f170-8e7c-50801871ba11",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							25,
						},
						name = "Black Mage",
						uuid = "7d29d011-193f-fbee-8a59-1d3519c85c56",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif not player or not player.alive then return false end\nlocal stack = TensorCore.getBuff(player, 3293)\nreturn stack ~= nil and stack.duration > 0.3 and stack.duration <= 6",
						name = "Your Thunderous Echo expires soon",
						uuid = "b26c0308-3118-0894-92b1-941493e4e7c6",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			eventType = 3,
			name = "[Mit] Gladiator Savage - Personal Thunderous Echo Manaward",
			timeout = 13,
			uuid = "6dbc6631-afd1-7a58-b1f0-920061e87642",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=eventArgs\nlocal ms=e.startTime+e.duration*1000-Now()\nif ms>0 and ms<30000 then\n AnyoneCore.addWorldTextCountdown(ms,{x=e.x,y=e.y+1,z=e.z},0xFFFFFFFF,true,1.2)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"9dc29016-b868-169f-946f-20f87085e256",
								true,
							},
							
							{
								"14170140-339b-ec79-a34c-e7f3a631cd75",
								true,
							},
						},
						name = "Continuous tower countdown",
						uuid = "8a5c946b-a029-c3d9-8795-6ba12669f38f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sil’dihn",
						uuid = "9dc29016-b868-169f-946f-20f87085e256",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.aoeID==30314 or eventArgs.aoeID==30636",
						dequeueIfLuaFalse = true,
						name = "Monument tower AoE",
						uuid = "14170140-339b-ec79-a34c-e7f3a631cd75",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Gladiator",
			eventType = 18,
			name = "[Timer] Gladiator - All Monument towers",
			timeout = 2,
			uuid = "7911bf0c-551f-7a77-b6da-0ed7c8887546",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Sildihn criterion",
			name = "Zeless Gah",
			uuid = "e2a8b718-0956-b8e5-a3dc-dbb6c9473fdd",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "d3684d86-52ba-bc54-9e60-ff7c19288f77",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Zeless Gah",
						uuid = "9318db1e-52e8-42e8-973a-f978a6c09168",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local state = data.zeless_infern_brand3\nif not state then\n    state = {}\n    data.zeless_infern_brand3 = state\nend\n\nif state.second_drawn then\n    self.used = true\n    return\nend\n\nlocal player = TensorCore.mGetPlayer()\nif not player or not player.pos then\n    self.used = true\n    return\nend\n\nlocal centerX = 289.0\nlocal centerZ = -105.0\nlocal source = {\n    x = player.pos.x,\n    y = player.pos.y,\n    z = player.pos.z\n}\nlocal isNorth\nif state.first_is_north ~= nil then\n    isNorth = not state.first_is_north\nelse\n    isNorth = player.pos.z < centerZ\nend\nlocal target = {\n    x = centerX,\n    y = player.pos.y,\n    z = isNorth and -119.0 or -91.0\n}\nlocal distance = TensorCore.getDistance2d(source, target)\nif not distance or distance < 0.5 then\n    state.second_drawn = true\n    self.used = true\n    return\nend\n\nlocal heading = TensorCore.getHeadingToTarget(source, target)\nlocal tipLength = math.min(2.5, math.max(1.5, distance * 0.35))\nlocal baseLength = math.max(0.5, distance - tipLength)\nlocal scale = math.min(1.4, math.max(0.7, distance / 10.0))\nlocal drawer = TensorCore.getCachedDrawer(\n    0xFFFFFFFF,\n    0xFF80FF80,\n    0xFF22AA22,\n    0xFFFFFFFF,\n    2\n)\ndrawer:addTimedArrow(\n    5500,\n    source.x, source.y, source.z,\n    heading,\n    baseLength, 0.65 * scale,\n    tipLength, 1.6 * scale,\n    0, false, Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n)\nAnyoneCore.addTimedWorldText(\n    5500,\n    \"JP BAIT 2\",\n    target,\n    0xFF80FF80,\n    true,\n    1.4\n)\n\nstate.second_drawn = true\nself.used = true",
						conditions = 
						{
							
							{
								"74539c4c-6cc7-fbac-8e59-6a878fad3db9",
								true,
							},
							
							{
								"a821814a-8005-532a-a04b-1eaf39654f34",
								true,
							},
							
							{
								"faf56e8d-d9eb-bbc8-b15a-15e6e1baccc4",
								true,
							},
							
							{
								"18406b71-c306-b716-8b57-4fa6aa8bc3d0",
								true,
							},
						},
						displayPath = "Sildihn criterion/Zeless Gah",
						name = "JP second bait arrow",
						uuid = "6bc521d5-3139-c1d9-b9b9-c304059b51ab",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "a61d3b68-e59b-554c-a2e9-81812af44e10",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Zeless Gah",
						uuid = "d5a592c6-e55e-92b1-88c7-13cdce7f5e66",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Zeless portal caster",
						uuid = "a821814a-8005-532a-a04b-1eaf39654f34",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Zeless Gah",
						eventArgType = 2,
						eventSpellID = 29845,
						name = "Portal activation",
						uuid = "faf56e8d-d9eb-bbc8-b15a-15e6e1baccc4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Zeless Gah",
						eventArgOptionType = 2,
						eventArgType = 3,
						eventTargetContentID = 11394,
						name = "Red portal wave",
						uuid = "18406b71-c306-b716-8b57-4fa6aa8bc3d0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "74539c4c-6cc7-fbac-8e59-6a878fad3db9",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			enabled = false,
			eventType = 2,
			name = "[Draw] Zeless Infern Brand 3 - JP Second Bait",
			uuid = "57f52b11-fe8f-6244-9bda-450fe345ba4e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "99079667-6fec-21e0-9988-88a89acece1b",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Zeless Gah",
						uuid = "48601900-51a3-38e4-8361-86caae16056b",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if data.zeless_cut_mode==5 then self.used=true;return end\nlocal p=TensorCore.mGetPlayer();local assigned=false\nif p then for id=3268,3275 do if TensorCore.getBuff(p,id) then assigned=true;break end end end\nif not assigned then self.used=true;return end\nlocal now=GUI:GetTime()\nlocal previous=_G.JacobZelessFirstCut\nif previous and now<previous.expires then self.used=true;return end\n\nlocal font = TensorCore.mGetEntity(eventArgs.entityID)\nif not font or not font.pos then\n    self.used = true\n    return\nend\n\nlocal centerX = 289.0\nlocal centerZ = -105.0\nlocal dx = font.pos.x - centerX\nlocal dz = font.pos.z - centerZ\n\nlocal firstText\nlocal firstColor\nif math.abs(dx) > math.abs(dz) then\n    firstText = \"CUT BLUE FIRST\"\n    firstColor = GUI:ColorConvertFloat4ToU32(.25,.5,1,1)\nelse\n    firstText = \"CUT RED FIRST\"\n    firstColor = GUI:ColorConvertFloat4ToU32(1,.25,.25,1)\nend\n\nlocal textPosition = {\n    x = centerX,\n    y = font.pos.y + 3.0,\n    z = centerZ\n}\nAnyoneCore.addTimedWorldText(15000, firstText, textPosition, firstColor, true, 1.5)\n_G.JacobZelessFirstCut={started=now,blue=math.abs(dx)>math.abs(dz),color=firstColor,expires=GUI:GetTime()+35}\nself.used = true",
						conditions = 
						{
							
							{
								"d2240704-380b-82c7-9bf1-7952e564427e",
								true,
							},
							
							{
								"86edd801-4756-38d9-936e-f373f41566bb",
								true,
							},
						},
						displayPath = "Sildihn criterion/Zeless Gah",
						name = "First Cut Direction",
						uuid = "00e49941-8501-e17e-a7fe-ebf0ff7c63bd",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "4cb7c0e1-2b89-ef58-86ac-f592914356a8",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Zeless Gah",
						uuid = "f7852ad2-a57f-0312-89f1-7250ef990838",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11397,
						name = "Zeless Arcane Font",
						uuid = "86edd801-4756-38d9-936e-f373f41566bb",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "d2240704-380b-82c7-9bf1-7952e564427e",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			eventType = 5,
			name = "[Draw] Zeless Infern Brand 2 - First Cut",
			throttleTime = 15000,
			uuid = "60a471ab-2050-f4fe-b3e9-5145557d1bba",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "29511bb3-720a-251e-9a0b-ed58010818e3",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Zeless Gah",
						uuid = "278b50eb-6a9a-d165-89ec-4c8e369436cf",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local state = data.zeless_infern_brand3\nif not state then\n    state = {}\n    data.zeless_infern_brand3 = state\nend\n\nif state.first_drawn then\n    self.used = true\n    return\nend\n\nlocal player = TensorCore.mGetPlayer()\nif not player or not player.pos then\n    self.used = true\n    return\nend\n\nlocal centerX = 289.0\nlocal centerZ = -105.0\nlocal source = {\n    x = player.pos.x,\n    y = player.pos.y,\n    z = player.pos.z\n}\nlocal isNorth = player.pos.z < centerZ\nlocal target = {\n    x = centerX,\n    y = player.pos.y,\n    z = isNorth and -119.0 or -91.0\n}\nlocal distance = TensorCore.getDistance2d(source, target)\nif not distance or distance < 0.5 then\n    state.first_drawn = true\n    state.first_is_north = isNorth\n    self.used = true\n    return\nend\n\nlocal heading = TensorCore.getHeadingToTarget(source, target)\nlocal tipLength = math.min(2.5, math.max(1.5, distance * 0.35))\nlocal baseLength = math.max(0.5, distance - tipLength)\nlocal scale = math.min(1.4, math.max(0.7, distance / 10.0))\nlocal drawer = TensorCore.getCachedDrawer(\n    0xFFFFFFFF,\n    0xFF80FF80,\n    0xFF22AA22,\n    0xFFFFFFFF,\n    2\n)\ndrawer:addTimedArrow(\n    5500,\n    source.x, source.y, source.z,\n    heading,\n    baseLength, 0.65 * scale,\n    tipLength, 1.6 * scale,\n    0, false, Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n)\nAnyoneCore.addTimedWorldText(\n    5500,\n    \"JP BAIT 1\",\n    target,\n    0xFF80FF80,\n    true,\n    1.4\n)\nAnyoneCore.addTimedWorldText(\n    3000,\n    \"HOLD FOR TELEPORT\",\n    source,\n    0xFFFFFFFF,\n    true,\n    1.0\n)\n\nstate.first_drawn = true\nstate.first_is_north = isNorth\nself.used = true",
						conditions = 
						{
							
							{
								"f6bf5b3b-433e-93ac-b6be-23d26540da01",
								true,
							},
							
							{
								"945141c1-ff03-f8de-9200-5454e359f2ec",
								true,
							},
							
							{
								"5b59233e-a7da-4235-88b4-3c9896ce7732",
								true,
							},
							
							{
								"276173f7-3cab-9e10-81e1-05c586322014",
								true,
							},
						},
						displayPath = "Sildihn criterion/Zeless Gah",
						name = "JP first bait arrow",
						uuid = "3e27e513-f7ff-2eea-a3ed-39e358e39aac",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "20c60be8-356e-f6d3-b3d5-93bf02a6e3ea",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Zeless Gah",
						uuid = "9b9bd74e-61c5-adf4-a537-8145b4695b2d",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Zeless portal caster",
						uuid = "945141c1-ff03-f8de-9200-5454e359f2ec",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Zeless Gah",
						eventArgType = 2,
						eventSpellID = 29845,
						name = "Portal activation",
						uuid = "5b59233e-a7da-4235-88b4-3c9896ce7732",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Zeless Gah",
						eventArgOptionType = 2,
						eventArgType = 3,
						eventTargetContentID = 11395,
						name = "Blue portal wave",
						uuid = "276173f7-3cab-9e10-81e1-05c586322014",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "f6bf5b3b-433e-93ac-b6be-23d26540da01",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			enabled = false,
			eventType = 2,
			name = "[Draw] Zeless Infern Brand 3 - JP First Bait",
			uuid = "e7aa613b-62b8-6aee-8e19-6df3ae34df4e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "b6a5fba0-d266-8c41-a9ab-94e49ae4819d",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Gladiator of Sil'dih",
						uuid = "ef96dffc-7952-5844-8dc1-d9f17e954e7b",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Zeless Gah",
						uuid = "8ecab179-2363-3f6c-b148-8691c78e7201",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local a=eventArgs\nif not a or a.kind~=\"Gain\" or a.buffID<3272 or a.buffID>3275 then self.used=true;return end\nlocal seconds=math.max(1,math.min(a.buffDuration>0 and a.buffDuration or 20,30))\nAnyoneCore.addTimedWorldTextOnEnt(math.floor(seconds*1000),tostring(a.buffID-3271),a.entityID,0xFFFFFFFF,true,1.5,2)\nself.used=true",
						conditions = 
						{
							
							{
								"499b137e-3219-f86e-87c6-1fe77b5a8e59",
								true,
							},
							
							{
								"5a1bb51b-f6b2-3207-b0b4-55b2357c2a98",
								true,
							},
						},
						displayPath = "Sildihn criterion/Zeless Gah",
						name = "Draw flame number above player",
						uuid = "aa509a45-886b-df83-9930-8a4d2e0338ae",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "a3f1c5e7-427f-bdfd-bab9-aedac749cfcb",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Zeless Gah",
						uuid = "b5561a4c-ee88-68c0-838b-3468d74de8f9",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Zeless Gah",
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sil'dihn maps",
						uuid = "499b137e-3219-f86e-87c6-1fe77b5a8e59",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgType = 2,
						eventBuffID = 3272,
						name = "Flame 1",
						uuid = "6e5c1bea-29e0-d7e4-97fd-060f7e34ec25",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgType = 2,
						eventBuffID = 3273,
						name = "Flame 2",
						uuid = "c8ae47bf-edbe-2b95-b418-724d61fcbaef",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgType = 2,
						eventBuffID = 3274,
						name = "Flame 3",
						uuid = "fe98c21c-a5cb-072e-8867-d6e1c4487d91",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgType = 2,
						eventBuffID = 3275,
						name = "Flame 4",
						uuid = "9a31d1ef-c9c2-d2e9-adfd-983234618cc2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Filter",
						conditions = 
						{
							
							{
								"6e5c1bea-29e0-d7e4-97fd-060f7e34ec25",
								true,
							},
							
							{
								"c8ae47bf-edbe-2b95-b418-724d61fcbaef",
								true,
							},
							
							{
								"fe98c21c-a5cb-072e-8867-d6e1c4487d91",
								true,
							},
							
							{
								"9a31d1ef-c9c2-d2e9-adfd-983234618cc2",
								true,
							},
						},
						dequeueIfLuaFalse = true,
						matchAnyBuff = true,
						name = "Flame-number event",
						partyTargetNumber = 0,
						uuid = "5a1bb51b-f6b2-3207-b0b4-55b2357c2a98",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			enabled = false,
			eventType = 8,
			name = "[Draw] Sil'dihn Third Boss - Flame Number",
			uuid = "f9886183-b9fd-5c2b-9db9-a965c0ecf842",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "3940b40f-9147-236b-8b7b-dae40163b4ac",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Zeless Gah",
						uuid = "c164b092-ce7f-9959-b573-3f1cf8705248",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer()\nif not p then self.used=true;return end\nlocal now=GUI:GetTime()\nlocal finish=now+eventArgs.channelTimeMax+.75\nlocal s={started=now,expires=finish+18,deadline=finish,jumps=0,hit={},targets={},cleaves=0}\n_G.JacobZelessFiresteel=s\nfor _,e in pairs(TensorCore.getEntityGroupList('Party') or {}) do\n if e.hp.current>0 then\n  local id=e.id\n  AnyoneCore.addWorldTextCountdown(math.max(1,(finish-now)*1000),setmetatable({entityID=id},{__index=function(t,k) local e=TensorCore.mGetEntity(t.entityID);if not e then return 0 end;if k=='x' then return e.pos.x elseif k=='y' then return e.pos.y+1 elseif k=='z' then return e.pos.z end end}),0xFFFFFFFF,true,.9)\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"44f94073-ba8f-86f3-b40b-60f4a25ea50a",
								true,
							},
							
							{
								"0ec95893-1955-52fa-b161-7e2d315f9395",
								true,
							},
							
							{
								"00dc1558-8be7-4308-bc20-c18750ce4f20",
								true,
							},
						},
						displayPath = "Sildihn criterion/Zeless Gah",
						name = "Draw player AoEs and assignment spots",
						uuid = "1faf8ed2-87d7-681e-a1e6-c52da2f6045e",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "f4a9ecd5-1c90-a153-8535-b79025778b6f",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Zeless Gah",
						uuid = "dd0bc8e3-1de3-4832-9584-5ca3823e7280",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Zeless Gah",
						uuid = "0ec95893-1955-52fa-b161-7e2d315f9395",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Zeless Gah",
						eventArgType = 2,
						eventSpellID = 29872,
						name = "Firesteel Strike",
						uuid = "00dc1558-8be7-4308-bc20-c18750ce4f20",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "44f94073-ba8f-86f3-b40b-60f4a25ea50a",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			eventType = 3,
			name = "[Draw] Zeless Firesteel Strike - Player AoEs & Spots",
			uuid = "1f1ba07b-327c-69bb-a3f0-d78ff6e1b0cc",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "68c4fd67-55c9-1d0a-a5b0-b842c90610c4",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Zeless Gah",
						uuid = "b8614097-dc72-c682-a6ef-c394b9cdcda4",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local player = TensorCore.mGetPlayer()\nif not player or player.localmapid ~= 1075 then\n    self.used = true\n    return\nend\n\nlocal vfx = tonumber(vfxID)\nif vfx ~= 24 and vfx ~= 61 and vfx ~= 120 then\n    self.used = true\n    return\nend\n\nlocal brand = TensorCore.mGetEntity(primaryEntityID)\nlocal target = TensorCore.mGetEntity(secondaryEntityID)\nif not brand or not target or not brand.pos or not target.pos then\n    self.used = true\n    return\nend\n\nlocal function flameNumber(entity)\n    if not entity then\n        return nil\n    end\n    if TensorCore.getBuff(entity, 3272) then return 1 end\n    if TensorCore.getBuff(entity, 3273) then return 2 end\n    if TensorCore.getBuff(entity, 3274) then return 3 end\n    if TensorCore.getBuff(entity, 3275) then return 4 end\n    return nil\nend\n\nlocal targetNumber = flameNumber(target)\nlocal nextNumber = 99\nlocal party = TensorCore.getEntityGroupList(\"Party\") or {}\nlocal seen = {}\nlocal function considerPartyMember(entityID)\n    if not entityID or entityID == 0 or entityID == -1 or seen[entityID] then\n        return\n    end\n    seen[entityID] = true\n    local number = flameNumber(TensorCore.mGetEntity(entityID))\n    if number and number < nextNumber then\n        nextNumber = number\n    end\nend\nfor _, member in pairs(party) do\n    if member then\n        considerPartyMember(member.id)\n    end\nend\nconsiderPartyMember(player.id)\nlocal targetID = tonumber(secondaryEntityID)\nlocal playerID = tonumber(player.id)\nlocal isMine = targetID and playerID and targetID == playerID\nlocal isMyTurn = isMine and targetNumber and targetNumber == nextNumber\nlocal overlay = Argus2.RenderFlags.FLAG_RENDER_OVERLAY\n\nlocal drawer\nif isMyTurn then\n    drawer = TensorCore.getCachedDrawer(0xFF40FF40, 0xFF40FF40, 0xFF20AA20, 0xFFFFFFFF, 3)\nelseif isMine then\n    drawer = TensorCore.getCachedDrawer(0xFF80C0FF, 0xFF80C0FF, 0xFF4060AA, 0xFFFFFFFF, 2)\nelse\n    drawer = TensorCore.getCachedDrawer(0xFF707070, 0xFF707070, 0xFF404040, 0xFFFFFFFF, 1)\nend\n\ndrawer:addTimedLine(\n    10000,\n    brand.pos.x,\n    brand.pos.y + 0.15,\n    brand.pos.z,\n    target.pos.x,\n    target.pos.y + 0.15,\n    target.pos.z,\n    isMyTurn and 0.35 or 0.16,\n    isMyTurn and 0.8 or 0.35,\n    0\n)\n\nself.used = true",
						conditions = 
						{
							
							{
								"d579dc6d-dd93-8b32-9632-4340934db70d",
								true,
							},
							
							{
								"4c6b8730-f618-3329-be7b-3932a6b8bafb",
								true,
							},
						},
						displayPath = "Sildihn criterion/Zeless Gah",
						name = "Highlight current Firesteel tether",
						uuid = "5916f512-7bed-3bc0-b63f-01b75fe812a6",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "46f37e4b-68ae-364d-9fff-2028f615cf97",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Zeless Gah",
						uuid = "bedc0139-ed96-9f2a-a27b-4a51f854c956",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Zeless Gah",
						eventArgOptionType = 2,
						eventArgType = 3,
						eventEntityContentID = 11394,
						name = "Infern Brand",
						uuid = "4c6b8730-f618-3329-be7b-3932a6b8bafb",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "d579dc6d-dd93-8b32-9632-4340934db70d",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			enabled = false,
			eventType = 27,
			name = "[Draw] Zeless Gah - Firesteel tether order",
			timeout = 10,
			uuid = "973dc016-fc89-f21d-95ec-0051e9bb6024",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=_G.JacobZelessFiresteel\nlocal party=TensorCore.getEntityGroupList('Party') or {}\nlocal green=TensorCore.getStaticDrawer(0x6033FF66,2)\nlocal red=TensorCore.getStaticDrawer(0x603333FF,2)\nif s and GUI:GetTime()>=s.started and GUI:GetTime()<s.expires and s.jumps<2 then\n for _,e in pairs(party) do\n  if e.hp.current>0 and not s.hit[e.id] then\n   local clear=true\n   for _,other in pairs(party) do\n    if other.id~=e.id and other.hp.current>0 and (e.pos.x-other.pos.x)^2+(e.pos.z-other.pos.z)^2<100 then clear=false;break end\n   end\n   local d=clear and green or red\n   d:addCircle(e.pos.x,e.pos.y+.05,e.pos.z,10,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n  end\n end\nend\nlocal cutting=false\nfor _,e in pairs(party) do for id=3268,3275 do if TensorCore.getBuff(e,id) then cutting=true;break end end end\nlocal marker=TensorCore.getStaticDrawer(0xC0FFCC77,4)\nfor _,e in pairs(party) do\n if not cutting and e.hp.current>0 and TensorCore.getBuff(e,2941) then\n  marker:addCircle(e.pos.x,e.pos.y+.1,e.pos.z,1.5,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"d644edb0-6ad2-c76f-9930-4c68ea92534c",
								true,
							},
							
							{
								"9a566efb-d682-b99d-901d-80deee621804",
								true,
							},
						},
						name = "[Draw] Zeless - Firesteel Spread Safety",
						uuid = "a6240434-7dc7-577f-b8d0-65627cef1e0b",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "d644edb0-6ad2-c76f-9930-4c68ea92534c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and p.incombat and math.abs(p.pos.y-533)<3 and math.abs(p.pos.x-289)<25 and math.abs(p.pos.z+105)<25",
						name = "Firesteel active",
						uuid = "9a566efb-d682-b99d-901d-80deee621804",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			eventType = 13,
			name = "[Draw] Zeless - Firesteel Spread Safety",
			timeout = 2,
			uuid = "799939e6-b976-7323-92ae-8943d1c5a68e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=_G.JacobZelessFiresteel\nlocal now=GUI:GetTime()\nif not s or now<s.started or now>s.expires then self.used=true;return end\nlocal id=eventArgs.spellID\nif id==29873 or id==29874 or id==30406 or id==30407 then\n s.jumps=s.jumps+1\n for _,target in ipairs(eventArgs.hitTargets or {}) do\n  if not s.hit[target] then s.hit[target]=true;s.targets[#s.targets+1]=target end\n end\n if s.jumps==1 then\n  s.deadline=now+1.3\n  for _,e in pairs(TensorCore.getEntityGroupList('Party') or {}) do\n   if e.hp.current>0 and not s.hit[e.id] then\n    AnyoneCore.addWorldTextCountdown(1300,setmetatable({entityID=e.id},{__index=function(t,k) local e=TensorCore.mGetEntity(t.entityID);if not e then return 0 end;if k=='x' then return e.pos.x elseif k=='y' then return e.pos.y+1 elseif k=='z' then return e.pos.z end end}),0xFFFFFFFF,true,.9)\n   end\n  end\n end\nelse\n s.cleaves=s.cleaves+1\n if s.cleaves>=2 then _G.JacobZelessFiresteel=nil end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"bffc3ebd-30db-b3a0-b281-f7ff76046b8f",
								true,
							},
							
							{
								"72de7ab9-5107-f93b-a301-b46f1186c52a",
								true,
							},
						},
						name = "[State] Zeless - Firesteel Hits and Cleaves",
						uuid = "5aa269ec-b35d-d86d-a7dd-7c9fd60d7068",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "bffc3ebd-30db-b3a0-b281-f7ff76046b8f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Firesteel hit",
						spellIDList = 
						{
							29873,
							29874,
							30406,
							30407,
							29876,
							29877,
							30408,
							30409,
						},
						uuid = "72de7ab9-5107-f93b-a301-b46f1186c52a",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			eventType = 2,
			name = "[State] Zeless - Firesteel Hits and Cleaves",
			timeout = 2,
			uuid = "1f78f003-4447-3ff7-ad89-5ff8826c087b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e then self.used=true;return end\nlocal a\nfor _,v in ipairs(Argus.getCurrentAOEs()) do if v.entityID==e.id and v.aoeID==eventArgs.spellID then a=v;break end end\nif not a then self.used=true;return end\nlocal ms=math.max(1,(eventArgs.channelTimeMax+.3)*1000)\nlocal second=eventArgs.spellID==29854 or eventArgs.spellID==30398\nlocal shape=TensorCore.getStaticDrawer(0x503333FF,2):addTimedCone(ms,a.x,a.y+.05,a.z,65,math.pi/6,a.heading,second and math.max(0,ms-2200) or 0,false,true)\n_G.JacobZelessPizzaShapes=_G.JacobZelessPizzaShapes or {}\n_G.JacobZelessPizzaShapes[tostring(e.id)..':'..eventArgs.spellID]=shape\nAnyoneCore.addWorldTextCountdown(ms,{x=a.x+12*math.sin(a.heading),y=a.y+1,z=a.z+12*math.cos(a.heading)},0xFFFFFFFF,true,.85)\nself.used=true",
						conditions = 
						{
							
							{
								"90c119aa-e0da-35e1-aa97-14ba1016cf1a",
								true,
							},
							
							{
								"8e8277b4-c550-3f52-ba2f-87fdf24a7d25",
								true,
							},
							
							{
								"7681f812-c5fa-3286-b7b7-514412b9e830",
								true,
							},
						},
						name = "[Draw/Timer] Zeless - Cast Shadow Pizzas",
						uuid = "03a64bb9-8374-f244-b9c7-6ee996e587e8",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "90c119aa-e0da-35e1-aa97-14ba1016cf1a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Cast Shadow cones",
						spellIDList = 
						{
							29852,
							29854,
							30397,
							30398,
						},
						uuid = "8e8277b4-c550-3f52-ba2f-87fdf24a7d25",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "for _,a in ipairs(Argus.getCurrentAOEs()) do if a.entityID==eventArgs.entityID and a.aoeID==eventArgs.spellID then return true end end;return false",
						name = "AoE ready",
						uuid = "7681f812-c5fa-3286-b7b7-514412b9e830",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			eventType = 3,
			name = "[Draw/Timer] Zeless - Cast Shadow Pizzas",
			timeout = 2,
			uuid = "a09ac83b-19eb-eef9-8841-02f55a005b54",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local t=_G.JacobZelessPizzaShapes;local k=tostring(eventArgs.entityID)..':'..eventArgs.spellID;if t and t[k] then Argus.deleteTimedShape(t[k]);t[k]=nil end;self.used=true",
						conditions = 
						{
							
							{
								"cee49f7b-3d6f-b737-a496-e298bb32e0bf",
								true,
							},
							
							{
								"7eb40236-c7a0-d5cb-834c-f7d950e9ece5",
								true,
							},
						},
						name = "[State] Zeless - Clear Cast Shadow",
						uuid = "096089af-9e41-26dc-a94a-80a0652e293d",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "cee49f7b-3d6f-b737-a496-e298bb32e0bf",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Cone resolved",
						spellIDList = 
						{
							29852,
							29854,
							30397,
							30398,
						},
						uuid = "7eb40236-c7a0-d5cb-834c-f7d950e9ece5",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			eventType = 2,
			name = "[State] Zeless - Clear Cast Shadow",
			timeout = 2,
			uuid = "98fac810-60d2-424f-a35b-2a4db6cceb6e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "AnyoneCore.Shotcall('AoE',true,5,false);self.used=true",
						conditions = 
						{
							
							{
								"41d8ee3b-ff92-16f7-863f-0176f8b90df1",
								true,
							},
							
							{
								"8c82b928-004f-8a82-86bd-5912c80d226f",
								true,
							},
							
							{
								"8658dc62-efae-071c-818d-ac915c0f3f5d",
								true,
							},
						},
						name = "[Call] Zeless - Show of Strength",
						uuid = "1d9d3c8c-5cf6-2e82-b8c0-fa56b2b236e4",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "41d8ee3b-ff92-16f7-863f-0176f8b90df1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Show of Strength",
						spellIDList = 
						{
							29871,
							30405,
						},
						uuid = "8c82b928-004f-8a82-86bd-5912c80d226f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer();if not p then return false end;local j=p.job;return j==19 or j==21 or j==32 or j==37 or j==24 or j==28 or j==33 or j==40",
						name = "Tank or healer",
						uuid = "8658dc62-efae-071c-818d-ac915c0f3f5d",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			eventType = 3,
			name = "[Call] Zeless - Show of Strength",
			timeout = 2,
			uuid = "3191649a-0295-714c-9a00-a87b912c02d9",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local w=_G.JacobZelessNumberPlan\nlocal previous=_G.JacobZelessNumber\nlocal announce=not previous or previous.number~=w.number\n_G.JacobZelessNumber={key=w.key,number=w.number,lastSeen=GUI:GetTime()}\nlocal s=_G.JacobZelessFirstCut\nlocal color=s and GUI:GetTime()<s.expires and s.color or 0xFFFFFFFF\nAnyoneCore.addTimedWorldTextOnEnt(w.ms,tostring(w.number),w.player.id,color,true,1.6,2.8)\nif announce then AnyoneCore.Shotcall('Number '..w.number,true,4,false) end\nself.used=true",
						conditions = 
						{
							
							{
								"945690a3-c028-c8c1-89e0-9fd581f6dc9d",
								true,
							},
							
							{
								"e35504ee-198c-9512-a3dd-654b45f915ec",
								true,
							},
						},
						name = "[Label/Call] Zeless - Personal Cut Number",
						uuid = "f7cdd5f9-b490-38af-9f8c-a44bb89187f3",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "945690a3-c028-c8c1-89e0-9fd581f6dc9d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.incombat then _G.JacobZelessNumber=nil;return false end\nlocal b,n,key\nfor id=3268,3275 do local v=TensorCore.getBuff(p,id);if v and v.duration>0 then b=v;n=id<=3271 and id-3267 or id-3271;key=id;break end end\nif not b then local s=_G.JacobZelessNumber;if s and GUI:GetTime()-(s.lastSeen or 0)>3 then _G.JacobZelessNumber=nil end;return false end\nlocal state=_G.JacobZelessNumber\nif state and state.key==key then state.lastSeen=GUI:GetTime();return false end\n_G.JacobZelessNumberPlan={key=key,number=n,ms=b.duration*1000,player=p}\nreturn true",
						name = "Number changed",
						uuid = "e35504ee-198c-9512-a3dd-654b45f915ec",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			name = "[Label/Call] Zeless - Personal Cut Number",
			throttleTime = 250,
			timeout = 2,
			uuid = "cb090d70-9e58-eedb-afd0-76fc88ab9cc1",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "for _,id in ipairs((_G.JacobZelessPortalPredictions or {}).draws or {}) do Argus.deleteTimedShape(id) end;_G.JacobZelessPortalPredictions=nil;_G.JacobZelessCutTurn=nil;_G.JacobZelessFiresteel=nil;_G.JacobZelessNumber=nil;_G.JacobZelessFirstCut=nil;_G.JacobZelessBrand2=nil;_G.JacobZelessPortalAssignment=nil;for _,id in pairs(_G.JacobZelessPizzaShapes or {}) do Argus.deleteTimedShape(id) end;_G.JacobZelessPizzaShapes=nil;self.used=true",
						conditions = 
						{
							
							{
								"e77c7425-b4a5-7544-aae1-e5fb922a5eeb",
								true,
							},
						},
						name = "[State] Zeless - Wipe Reset",
						uuid = "dd40a1a2-ab43-926e-9a67-d499e85fa54a",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "e77c7425-b4a5-7544-aae1-e5fb922a5eeb",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			eventType = 9,
			name = "[State] Zeless - Wipe Reset",
			timeout = 2,
			uuid = "2ce35345-3c08-5165-a4b8-9e141d216aca",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local w=_G.JacobZelessCutTurnPlan\nif not w.state.called[w.key] then\n w.state.called[w.key]=true\n local old=data.zeless_cut_highlight\n if old and old.shape then Argus.deleteTimedShape(old.shape) end\n data.zeless_cut_highlight=nil\n local wanted=(w.blue and 453 or 449)+w.number\n for id,stack in pairs(w.state.lasers) do\n  if stack==wanted then\n   local e=TensorCore.mGetEntity(id);local b=e and TensorCore.getBuff(e,2397)\n   if b and b.stacks==wanted then\n    local color=GUI:ColorConvertFloat4ToU32(.2,1,.35,.7)\n    local d=TensorCore.getCachedDrawer(color,color,color,0xFFFFFFFF,3)\n    local shape=d:addTimedRectOnEnt(15000,id,w.blue and 30 or 40,1.2,nil,0,true,false,true,0,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n    if shape then data.zeless_cut_highlight={shape=shape,entityID=id,stack=wanted} end\n   end\n   break\n  end\n end\n AnyoneCore.Shotcall('Cut '..(w.blue and 'blue ' or 'red ')..w.number..' now',true,4,false)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"b5a26b3e-fd8f-a40f-bc3b-0a6d16cf63f2",
								true,
							},
							
							{
								"6cd3acf3-3807-ec19-adb6-1c506078761e",
								true,
							},
						},
						name = "[Call] Zeless - Cut Now",
						uuid = "3c80ed9d-5da8-9ff3-a3dc-2a7933608b5b",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "b5a26b3e-fd8f-a40f-bc3b-0a6d16cf63f2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if data.zeless_cut_mode==5 then return false end\nlocal p=TensorCore.mGetPlayer()\nlocal now=GUI:GetTime()\nif not p or not p.incombat then _G.JacobZelessCutTurn=nil;return false end\nlocal state=_G.JacobZelessCutTurn\nlocal ownOrder\nfor id=3268,3275 do if TensorCore.getBuff(p,id) then ownOrder=id<=3271 and id-3267 or id-3271;break end end\nlocal any=false;local ready=false\nfor _,e in pairs(TensorCore.getEntityGroupList('Party') or {}) do\n for id=3268,3275 do if TensorCore.getBuff(e,id) then any=true;if id>=3272 then ready=true end end end\nend\nif not any then\n if state and now-state.lastSeen>2 then _G.JacobZelessCutTurn=nil end\n return false\nend\nif not state or now<state.started or now-state.lastSeen>3 then\n if not ownOrder then return false end\n state={started=now,lastSeen=now,order=ownOrder,lasers={},called={}};_G.JacobZelessCutTurn=state\nend\nstate.lastSeen=now\nlocal count=0\nfor _,e in pairs(TensorCore.entityList('contentid=11394') or {}) do\n local b=TensorCore.getBuff(e,2397)\n if b and b.stacks>=450 and b.stacks<=457 then\n  state.lasers[e.id]=b.stacks;count=count+1\n end\nend\nlocal total=0;for _ in pairs(state.lasers) do total=total+1 end\nif total~=8 or not ready then return false end\nlocal broken=0\nfor id in pairs(state.lasers) do\n local e=TensorCore.mGetEntity(id)\n local b=e and TensorCore.getBuff(e,2397)\n if not b or b.stacks<450 or b.stacks>457 then broken=broken+1 end\nend\nif broken>=8 or broken%4+1~=state.order or state.called[broken] then return false end\nlocal vuln=TensorCore.getBuff(p,2941)\nif vuln and vuln.duration>0 then return false end\nlocal first=_G.JacobZelessFirstCut\nif not first or now>first.expires then return false end\nlocal blue=broken<4 and first.blue or broken>=4 and not first.blue\n_G.JacobZelessCutTurnPlan={state=state,key=broken,blue=blue,number=state.order}\nreturn true",
						name = "Own cut ready",
						uuid = "6cd3acf3-3807-ec19-adb6-1c506078761e",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			name = "[Call] Zeless - Cut Now",
			throttleTime = 250,
			timeout = 2,
			uuid = "1c63d21b-7c89-5155-9dba-f27c059cdf07",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local p=TensorCore.mGetPlayer();if p then AnyoneCore.Shotcall(TensorCore.getBuff(p,2941) and 'Stand behind partner' or 'Move in front of partner',true,5,false) end;self.used=true",
						conditions = 
						{
							
							{
								"3291428b-ad69-9c9e-b125-14d6e3c05778",
								true,
							},
							
							{
								"8efc91f6-12bb-2b27-8f56-aa626f439aa2",
								true,
							},
						},
						name = "[Call] Zeless - Cover Partner",
						uuid = "bdfa8f6b-97e5-d842-a280-a1ca223357c0",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "3291428b-ad69-9c9e-b125-14d6e3c05778",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 2,
						eventSpellID = 29875,
						name = "Blessed Beacon",
						uuid = "8efc91f6-12bb-2b27-8f56-aa626f439aa2",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			eventType = 3,
			name = "[Call] Zeless - Cover Partner",
			timeout = 2,
			uuid = "4da55b24-61e3-c7a2-9a29-9e736e402400",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local w=_G.JacobZelessCornerPlan\n_G.JacobZelessBrand2=w.key\nlocal p,q=w.player,w.goal\nlocal d=TensorCore.getStaticDrawer(0xFF66FF99,2)\nlocal dist=TensorCore.getDistance2d(p.pos,q)\nd:addTimedCircle(4000,q.x,q.y+.05,q.z,.7,0,false,true)\nif dist>1 then d:addTimedArrow(4000,p.pos.x,p.pos.y+.05,p.pos.z,TensorCore.getHeadingToTarget(p.pos,q),math.max(.1,dist-1),.7,1,1.3,0,false) end\nAnyoneCore.Shotcall('Start '..w.corner,true,5,false)\nself.used=true",
						conditions = 
						{
							
							{
								"622bc688-c224-793e-bac0-cf0786317343",
								true,
							},
							
							{
								"096e6e9d-4670-96fb-914b-28bc2ffe06e0",
								true,
							},
						},
						name = "[Guide/Call] Zeless - Cut Starting Corner",
						uuid = "b5692da9-0b25-c9fc-b02d-cbdb41a03dd4",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "622bc688-c224-793e-bac0-cf0786317343",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if data.zeless_cut_mode==5 then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.incombat then _G.JacobZelessBrand2=nil;return false end\nlocal n\nfor id=3268,3275 do if TensorCore.getBuff(p,id) then n=id<=3271 and id-3267 or id-3271;break end end\nif not n then return false end\nlocal red,blue;local ids={}\nfor _,e in pairs(TensorCore.entityList('contentid=11394') or {}) do\n local b=TensorCore.getBuff(e,2397)\n if b and b.stacks>=450 and b.stacks<=457 then\n  ids[#ids+1]=tostring(e.id)\n  if b.stacks==449+n then red=e end\n  if b.stacks==453+n then blue=e end\n end\nend\nif #ids~=8 or not red or not blue then return false end\ntable.sort(ids);local key=table.concat(ids,',')..':'..n\nif _G.JacobZelessBrand2==key then return false end\n-- Restrict staging to the strategy's SW/NE corners; choose the one\n-- nearer both of the player's numbered wires, with current position as tie-break.\nlocal sw={x=276,y=p.pos.y,z=-92}\nlocal ne={x=302,y=p.pos.y,z=-118}\nlocal function score(q)\n return math.abs(q.x-red.pos.x)+math.abs(q.z-blue.pos.z)+.0001*((q.x-p.pos.x)^2+(q.z-p.pos.z)^2)\nend\nlocal southwest=score(sw)<=score(ne)\n_G.JacobZelessCornerPlan={key=key,player=p,goal=southwest and sw or ne,corner=southwest and 'southwest' or 'northeast'}\nreturn true",
						name = "Numbered lines ready",
						uuid = "096e6e9d-4670-96fb-914b-28bc2ffe06e0",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			name = "[Guide/Call] Zeless - Cut Starting Corner",
			throttleTime = 250,
			timeout = 2,
			uuid = "94999aec-2568-cc70-875f-7acab3b7f871",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local w=_G.JacobZelessPortalAlert;w.state.called=true;AnyoneCore.Shotcall((w.north and 'North ' or 'South ')..(w.inside and 'in' or 'out'),true,6,false);self.used=true",
						conditions = 
						{
							
							{
								"234b20ab-a026-9567-b960-17093cb8ee3e",
								true,
							},
							
							{
								"02667bd7-c375-7ecc-babe-71fc81aa8d9f",
								true,
							},
						},
						name = "[Call] Zeless - Portal North South In Out",
						uuid = "6a93a7ba-dff4-0287-8045-57fab30ef25a",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "234b20ab-a026-9567-b960-17093cb8ee3e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.incombat then _G.JacobZelessPortalAssignment=nil;return false end\nlocal b=TensorCore.getBuff(p,2970)\nlocal timer=TensorCore.getBuff(p,3276)\nif not b or not timer then _G.JacobZelessPortalAssignment=nil;return false end\nlocal count=0\nfor _,e in pairs(TensorCore.getEntityGroupList('Party') or {}) do if TensorCore.getBuff(e,2970) then count=count+1 end end\nif count~=4 then return false end\nlocal v=b.stacks\nif v~=461 and v~=462 and v~=466 and v~=467 then return false end\nlocal now=GUI:GetTime();local s=_G.JacobZelessPortalAssignment\nif not s or s.code~=v then s={code=v,ready=now+.75};_G.JacobZelessPortalAssignment=s end\nif s.called or now<s.ready then return false end\n_G.JacobZelessPortalAlert={state=s,north=v==462 or v==466,inside=v==461 or v==466}\nreturn true",
						name = "Portal assignments ready",
						uuid = "02667bd7-c375-7ecc-babe-71fc81aa8d9f",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			name = "[Call] Zeless - Portal North South In Out",
			throttleTime = 250,
			timeout = 2,
			uuid = "6786b418-a8a8-8de3-b5fa-a36882cffcda",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local w=_G.JacobZelessPortalEffect\nlocal e=w.entity\nlocal now=GUI:GetTime()\nlocal s=_G.JacobZelessPortalPredictions\nif not s or now<s.started or now>s.expires then s={started=now,expires=now+18,portals={},draws={}};_G.JacobZelessPortalPredictions=s end\nlocal key=tostring(e.id)..':'..tostring(w.cw)\nif s.portals[key] then self.used=true;return end\nlocal h=e.pos.h+(w.cw and -math.pi/2 or math.pi/2)\nlocal dest={x=e.pos.x+10*math.sin(h),y=e.pos.y,z=e.pos.z+10*math.cos(h)}\ns.portals[key]={source={x=e.pos.x,y=e.pos.y,z=e.pos.z},dest=dest,time=now}\ns.expires=math.max(s.expires,now+14)\nfor _,ball in pairs(TensorCore.entityList('contentid=11396') or {}) do\n if (ball.pos.x-e.pos.x)^2+(ball.pos.z-e.pos.z)^2<1.5^2 then\n  local shape=TensorCore.getStaticDrawer(0x603333FF,2):addTimedCircle(11600,dest.x,dest.y+.05,dest.z,12,0,false,true)\n  if shape then s.draws[#s.draws+1]=shape end\n  AnyoneCore.addWorldTextCountdown(11600,{x=dest.x,y=dest.y+1,z=dest.z},0xFFFFFFFF,true,.9)\n  break\n end\nend\n-- Infern Brand 4 teleports Arcane Fonts instead of fireballs.\nfor _,font in pairs(TensorCore.entityList('contentid=11397')) do\n if (font.pos.x-e.pos.x)^2+(font.pos.z-e.pos.z)^2<1.5^2 then\n  local h=font.pos.h\n  s.mirrorFonts=s.mirrorFonts or {}\n  s.mirrorFonts[key]={x=dest.x,y=dest.y,z=dest.z,h=h,deadline=now+11.7}\n  local shape=TensorCore.getStaticDrawer(0x603333FF,2):addTimedRect(11700,dest.x-100*math.sin(h),dest.y+.05,dest.z-100*math.cos(h),200,10,h,0,false,true)\n  if shape then s.draws[#s.draws+1]=shape end\n  AnyoneCore.addWorldTextCountdown(11700,{x=dest.x,y=dest.y+1,z=dest.z},0xFFFFFFFF,true,.9)\n  break\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"93fb9dff-d3cc-eb4f-97e9-921bd22f6fe2",
								true,
							},
							
							{
								"1657647a-0abc-f7d2-bf66-baa6f01d05a8",
								true,
							},
						},
						name = "[Trial Draw] Zeless - Early Portal Fireball Prediction",
						uuid = "e13cac34-f3be-183f-a74e-5844ccfb4054",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "93fb9dff-d3cc-eb4f-97e9-921bd22f6fe2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local cw=eventArgs.a2==64 and eventArgs.a3==128\nlocal ccw=eventArgs.a2==256 and eventArgs.a3==512\nif not cw and not ccw then return false end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or math.abs(e.pos.y-533)>3 or math.abs(e.pos.x-289)>32 or math.abs(e.pos.z+105)>32 then return false end\n_G.JacobZelessPortalEffect={entity=e,cw=cw}\nreturn true",
						name = "Known portal effect pair",
						uuid = "1657647a-0abc-f7d2-bf66-baa6f01d05a8",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			eventType = 19,
			name = "[Draw] Zeless - Early Portal Fireball Prediction",
			timeout = 1,
			uuid = "98be2905-70d1-79dd-b17a-1bbccda70fe5",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local w=_G.JacobZelessPortalGuide\nw.assignment.drew=true\nlocal p,q=w.player,w.goal\nlocal d=TensorCore.getStaticDrawer(0xFF66FF99,2)\nd:addTimedCircle(w.ms,q.x,q.y+.05,q.z,.8,0,false,true)\nlocal dist=TensorCore.getDistance2d(p.pos,q)\nif dist>1 then d:addTimedArrow(w.ms,p.pos.x,p.pos.y+.05,p.pos.z,TensorCore.getHeadingToTarget(p.pos,q),math.max(.1,dist-1),.7,1,1.3,0,false) end\nself.used=true",
						conditions = 
						{
							
							{
								"af284359-fd99-4d20-841b-9516cfccd105",
								true,
							},
							
							{
								"ab6f1d61-9034-1e44-9917-e57086cf872d",
								true,
							},
						},
						name = "[Trial Guide] Zeless - Portal Preparation",
						uuid = "e1d0e5d5-8a14-00e1-bb08-e243390a1876",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "af284359-fd99-4d20-841b-9516cfccd105",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.incombat then return false end\nlocal b=TensorCore.getBuff(p,2970);local timer=TensorCore.getBuff(p,3276)\nlocal s=_G.JacobZelessPortalPredictions\nlocal assignment=_G.JacobZelessPortalAssignment\nlocal now=GUI:GetTime()\nif not b or not timer or not s or now<s.started or now>s.expires or not assignment or assignment.drew then return false end\nlocal v=b.stacks\nif v~=461 and v~=462 and v~=466 and v~=467 then return false end\nlocal north=v==462 or v==466\nlocal inside=v==461 or v==466\nlocal z=-105+(north and -1 or 1)*(inside and 5 or 15)\nlocal count=0;local latest=0;local goal;local best=math.huge\nfor _,portal in pairs(s.portals) do\n count=count+1;latest=math.max(latest,portal.time)\n local source=portal.source;local dest=portal.dest\n local low=source.z<dest.z and source or dest\n local high=source.z<dest.z and dest or source\n local q=(v==461 or v==462) and low or high\n if math.abs(q.x-289)<19 and math.abs(q.z+105)<19 and math.abs(source.x-289)<19 and math.abs(source.z+105)<19 and math.abs(dest.x-289)<19 and math.abs(dest.z+105)<19 and math.abs(q.z-z)<2 then\n  local score=(q.z-z)^2*100+(q.x-289)^2+.01*((q.x-p.pos.x)^2+(q.z-p.pos.z)^2)\n  if score<best then best=score;goal=q end\n end\nend\nif count<2 or now-latest<.5 or now<assignment.ready or not goal then return false end\n_G.JacobZelessPortalGuide={assignment=assignment,player=p,goal=goal,ms=math.max(1,math.min(10000,timer.duration*1000))}\nreturn true",
						name = "Portal endpoint ready",
						uuid = "ab6f1d61-9034-1e44-9917-e57086cf872d",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			name = "[Guide] Zeless - Portal Preparation",
			throttleTime = 250,
			timeout = 2,
			uuid = "5da5b664-e0cd-bcd9-87a7-8e5c6cdf807a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local w=data.zeless_after_portal_plan\nw.state.done[w.phase]=true\nlocal p,q=w.player,w.goal\nlocal d=TensorCore.getStaticDrawer(0xFF66FF99,3)\nd:addTimedCircle(w.ms,q.x,q.y+.1,q.z,1,0,false,true)\nlocal dist=TensorCore.getDistance2d(p.pos,q)\nif dist>1 then d:addTimedArrow(w.ms,p.pos.x,p.pos.y+.1,p.pos.z,TensorCore.getHeadingToTarget(p.pos,q),math.max(.1,dist-1),.7,1,1.5,0,false) end\nAnyoneCore.Shotcall(w.phase==1 and 'Bait first ward' or 'Bait second ward',true,w.ms/1000,false)\nself.used=true",
						conditions = 
						{
							
							{
								"ecfab922-f34f-cfc0-a68a-5b2de228f506",
								true,
							},
							
							{
								"574c3de9-42be-cd96-b9aa-e152c69277b1",
								true,
							},
						},
						name = "[Guide/Call] Zeless - After Teleport Bait",
						uuid = "2d8f07c6-bceb-b231-8ce2-71f69d8e8d16",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "ecfab922-f34f-cfc0-a68a-5b2de228f506",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif not p or not p.incombat or math.abs(p.pos.y-533)>3 then data.zeless_after_portal=nil;return false end\nlocal now=TensorReactions_CurrentCombatTimer\nlocal first=TensorCore.getBuff(p,3276)\nlocal second=TensorCore.getBuff(p,3277)\nlocal s=data.zeless_after_portal\nif first and (not s or not s.version or now<s.started or now>s.started+45) then\n s={version=2,started=now,firstSeen=true,secondSeen=second~=nil,done={}};data.zeless_after_portal=s\nend\nif not s or s.version~=2 or now>s.started+45 then return false end\nif first or not s.firstReady then\n s.lanes=s.lanes or {}\n for _,e in pairs(TensorCore.entityList('contentid=11394')) do\n  local b=TensorCore.getBuff(e,2397)\n  if b and b.stacks==449 then s.lanes[e.id]={x=e.pos.x,z=e.pos.z,h=e.pos.h} end\n end\nend\nif second then s.secondSeen=true end\nif s.firstSeen and not first and not s.firstReady then s.firstReady=now+.75 end\nif s.secondSeen and not second and not s.secondReady then s.secondReady=now+2 end\nlocal phase\nif s.firstReady and not s.done[1] and now>=s.firstReady then phase=1\nelseif s.secondReady and not s.done[2] and now>=s.secondReady then phase=2 end\nif not phase then return false end\n-- Select only after the relevant teleport animation has settled.\nlocal spots=data.zeless_fixed_bait_spots\nif not spots then\n spots={{x=289.02,y=533,z=-119.89},{x=283.1,y=533,z=-112.69},{x=294.79,y=533,z=-96.71},{x=289.33,y=533,z=-90.38}}\n data.zeless_fixed_bait_spots=spots\nend\nlocal goal;local best=math.huge\nlocal count=0\nfor _ in pairs(s.lanes or {}) do count=count+1 end\nif phase==1 and count==0 then return false end\nfor _,q in ipairs(spots) do\n local sameLane=true\n if phase==1 then\n  for _,line in pairs(s.lanes) do\n   local c,si=math.cos(line.h),math.sin(line.h)\n   local a=(p.pos.x-line.x)*c-(p.pos.z-line.z)*si\n   local b=(q.x-line.x)*c-(q.z-line.z)*si\n   if a*b<0 or math.abs(b)<.6 then sameLane=false;break end\n  end\n end\n local dist=(p.pos.x-q.x)^2+(p.pos.z-q.z)^2\n if sameLane and dist<best then best=dist;goal=q end\nend\nif not goal then return false end\ndata.zeless_after_portal_plan={state=s,phase=phase,player=p,goal=goal,ms=phase==1 and 3500 or 1800}\nreturn true",
						name = "Teleported",
						uuid = "574c3de9-42be-cd96-b9aa-e152c69277b1",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			name = "[Guide/Call] Zeless - After Teleport Bait",
			throttleTime = 100,
			timeout = 2,
			uuid = "88c18c95-a4e0-5c2a-93f0-f755fed2c081",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal target=TensorCore.mGetEntity(eventArgs.targetID)\nif not e then self.used=true;return end\nlocal h=target and TensorCore.getHeadingToTarget(e.pos,target.pos) or e.pos.h\nlocal ms=math.max(1,eventArgs.channelTimeMax*1000)\nTensorCore.getMoogleDrawer():addTimedCone(ms,e.pos.x,e.pos.y+.05,e.pos.z,40,math.pi/3,h,0,false,true)\nAnyoneCore.addWorldTextCountdown(ms,{x=e.pos.x+10*math.sin(h),y=e.pos.y+1,z=e.pos.z+10*math.cos(h)},0xFFFFFFFF,true,1)\nself.used=true",
						conditions = 
						{
							
							{
								"0e8d66db-f90e-5aa6-8c3d-d6ae75953c6e",
								true,
							},
							
							{
								"3fb0a774-5457-aa6e-998a-92b2373a1d78",
								true,
							},
						},
						name = "[Draw/Timer] Zeless - Firesteel Fracture",
						uuid = "f320943e-702c-dd89-9925-272fbb6ce0d9",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "0e8d66db-f90e-5aa6-8c3d-d6ae75953c6e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Fracture cast",
						spellIDList = 
						{
							29869,
							30404,
						},
						uuid = "3fb0a774-5457-aa6e-998a-92b2373a1d78",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			eventType = 3,
			name = "[Draw/Timer] Zeless - Firesteel Fracture",
			timeout = 2,
			uuid = "9ee8525e-a0f1-3654-8e10-4eb5ea4818d2",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e then self.used=true;return end\nlocal p=TensorCore.mGetPlayer();local assigned=false\nif p then for id=3268,3275 do if TensorCore.getBuff(p,id) then assigned=true;break end end end\nif not assigned then return end\nlocal now=TensorReactions_CurrentCombatTimer;local s=data.zeless_mirrors\nif not s or s.clock~='combat' then s={clock='combat',fonts={}};data.zeless_mirrors=s end\nif not s.fonts[e.id] then s.fonts[e.id]={x=e.pos.x,y=e.pos.y,z=e.pos.z,h=e.pos.h,deadline=now+21.65} end\nself.used=true",
						conditions = 
						{
							
							{
								"d1d7a5be-b5d6-52bc-9d73-1fd0b9c3d9d6",
								true,
							},
							
							{
								"9b8c945c-bd5a-1bb7-b8bb-e58eff3a7216",
								true,
							},
						},
						name = "[State] Zeless - Mirror Deadline",
						uuid = "fe380726-e9a9-386f-a62d-7738cbbf325d",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "d1d7a5be-b5d6-52bc-9d73-1fd0b9c3d9d6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventArgType = 2,
						eventEntityContentID = 11397,
						name = "Arcane Font appears",
						spellIDList = 
						{
							29850,
							29869,
							30404,
						},
						uuid = "9b8c945c-bd5a-1bb7-b8bb-e58eff3a7216",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			eventType = 5,
			name = "[State] Zeless - Mirror Deadline",
			timeout = 2,
			uuid = "40644ee5-1723-8f5c-aa7e-834a624fb079",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.zeless_mirrors;local now=TensorReactions_CurrentCombatTimer;local called=false\nlocal d=TensorCore.getMoogleDrawer()\nfor _,q in pairs(s.fonts) do\n if not q.drawn and q.deadline>now and q.deadline-now<=3 then\n  q.drawn=true;local ms=(q.deadline-now)*1000\n  d:addTimedRect(ms,q.x-100*math.sin(q.h),q.y+.05,q.z-100*math.cos(q.h),200,10,q.h,0,false,true)\n  AnyoneCore.addWorldTextCountdown(ms,{x=q.x,y=q.y+1,z=q.z},0xFFFFFFFF,true,1)\n  called=true\n end\nend\n\nself.used=true",
						conditions = 
						{
							
							{
								"fe7c9b8e-f289-04fd-be36-1ac69200f29a",
								true,
							},
							
							{
								"074f278c-4878-2614-a609-4f73f32caa9e",
								true,
							},
						},
						name = "[Draw/Timer] Zeless - Mirrors Soon",
						uuid = "e2d4a381-a573-f7f2-993d-a04f04710a01",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "fe7c9b8e-f289-04fd-be36-1ac69200f29a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.zeless_mirrors;local p=TensorCore.mGetPlayer()\nif not s or s.clock~='combat' or not p or not p.incombat then return false end\nlocal now=TensorReactions_CurrentCombatTimer\nfor _,q in pairs(s.fonts) do if not q.drawn and q.deadline>now and q.deadline-now<=3 then return true end end\nreturn false",
						name = "Three seconds before mirrors",
						uuid = "074f278c-4878-2614-a609-4f73f32caa9e",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			name = "[Draw/Timer] Zeless - Mirrors Soon",
			throttleTime = 100,
			timeout = 2,
			uuid = "a03db723-ad56-932e-a624-ba8b9e116c01",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local w=_G.JacobZelessPortalEffect\nlocal e=w.entity\nlocal now=GUI:GetTime()\nlocal s=_G.JacobZelessPortalPredictions\nif not s or now<s.started or now>s.expires then s={started=now,expires=now+18,portals={},draws={}};_G.JacobZelessPortalPredictions=s end\nlocal key=tostring(e.id)..':'..tostring(w.cw)\nif s.portals[key] then self.used=true;return end\nlocal h=e.pos.h+(w.cw and -math.pi/2 or math.pi/2)\nlocal dest={x=e.pos.x+10*math.sin(h),y=e.pos.y,z=e.pos.z+10*math.cos(h)}\ns.portals[key]={source={x=e.pos.x,y=e.pos.y,z=e.pos.z},dest=dest,time=now}\ns.expires=math.max(s.expires,now+14)\nfor _,ball in pairs(TensorCore.entityList('contentid=11396') or {}) do\n if (ball.pos.x-e.pos.x)^2+(ball.pos.z-e.pos.z)^2<1.5^2 then\n  local shape=TensorCore.getStaticDrawer(0x603333FF,2):addTimedCircle(11600,dest.x,dest.y+.05,dest.z,12,0,false,true)\n  if shape then s.draws[#s.draws+1]=shape end\n  AnyoneCore.addWorldTextCountdown(11600,{x=dest.x,y=dest.y+1,z=dest.z},0xFFFFFFFF,true,.9)\n  break\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"59d94361-1d04-9f6f-ad8a-3a6c84eb1bfc",
								true,
							},
							
							{
								"9c05a607-dab1-e27a-9f5b-a6adb26c156e",
								true,
							},
						},
						name = "[Trial Draw] Zeless - Portal Packed Animation",
						uuid = "3967dbda-0d16-6b5f-8142-09d125e26f47",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "59d94361-1d04-9f6f-ad8a-3a6c84eb1bfc",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local cw=eventArgs.a2==0x00400080\nlocal ccw=eventArgs.a2==0x01000200\nif not cw and not ccw then return false end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or math.abs(e.pos.y-533)>3 or math.abs(e.pos.x-289)>32 or math.abs(e.pos.z+105)>32 then return false end\n_G.JacobZelessPortalEffect={entity=e,cw=cw}\nreturn true",
						name = "Portal arrow animation",
						uuid = "9c05a607-dab1-e27a-9f5b-a6adb26c156e",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			enabled = false,
			eventType = 19,
			name = "[Trial Draw] Zeless - Portal Packed Animation",
			timeout = 2,
			uuid = "03dba3ee-fdf4-81b6-87c8-124b964fd888",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local id=eventArgs.spellID\nif id==29841 then\n data.zeless_cut_context={waveBeforeFlames=false};data.zeless_cut_mode=nil;data.zeless_cut5=nil\nelseif id==29882 then\n local c=data.zeless_cut_context\n if not c then c={};data.zeless_cut_context=c end\n c.waveBeforeFlames=true\nelseif id==29878 then\n local c=data.zeless_cut_context\n data.zeless_cut_mode=c and c.waveBeforeFlames and 5 or 2\n if data.zeless_cut_mode==5 then\n  data.zeless_cut5={started=TensorReactions_CurrentCombatTimer,waves=0,cuts=0,lasers={},called={},baited={}}\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"82710438-1536-62a8-81c9-bc63ab94c2c9",
								true,
							},
							
							{
								"50520012-12ce-075a-a8f5-470fe359f6aa",
								true,
							},
						},
						name = "[State] Zeless - Numbered Cut Phase",
						uuid = "76440dc6-9d86-4b8c-a4cc-0d05cc324f9f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "82710438-1536-62a8-81c9-bc63ab94c2c9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Phase casts",
						spellIDList = 
						{
							29841,
							29882,
							29878,
						},
						uuid = "50520012-12ce-075a-a8f5-470fe359f6aa",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			eventType = 3,
			name = "[State] Zeless - Numbered Cut Phase",
			timeout = 2,
			uuid = "d3ebff38-e42d-30ae-a61c-bc5a73c7b1af",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.zeless_cut5\nif data.zeless_cut_mode~=5 or not s then self.used=true;return end\nlocal now=TensorReactions_CurrentCombatTimer\nlocal id=eventArgs.spellID\nif id==29883 or id==30413 then\n if not s.lastWave or now-s.lastWave>1 then s.waves=s.waves+1;s.lastWave=now end\nelse\n s.cuts=s.cuts+1\n if s.firstBlue==nil then\n  local source=TensorCore.mGetEntity(eventArgs.entityID)\n  if source then\n   for _,q in pairs(s.lasers) do\n    if q.number==1 and (source.pos.x-q.x)^2+(source.pos.z-q.z)^2<1 then s.firstBlue=q.blue;break end\n   end\n  end\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"c886a3bf-8ab5-dad6-8c6f-672efcbc8c69",
								true,
							},
							
							{
								"ba095527-c9d9-7af2-a33f-925e958f39d1",
								true,
							},
						},
						name = "[State] Zeless - Brand 5 Cuts and Wards",
						uuid = "b0893f61-01bc-3d9f-837e-6d8caa3b07e9",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "c886a3bf-8ab5-dad6-8c6f-672efcbc8c69",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Cut or wave",
						spellIDList = 
						{
							29879,
							30410,
							29883,
							30413,
						},
						uuid = "ba095527-c9d9-7af2-a33f-925e958f39d1",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			eventType = 2,
			name = "[State] Zeless - Brand 5 Cuts and Wards",
			timeout = 2,
			uuid = "8adc825c-cf37-e401-8f6d-7dd80c7ff353",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.zeless_cut5\nlocal p=TensorCore.mGetPlayer()\nif eventArgs.kind==\"Gain\" and data.zeless_cut_mode==5 and s and p and eventArgs.entityID==p.id then\n local d=eventArgs.buffDuration\n if type(d)~=\"number\" or d<=0 then\n  local b=TensorCore.getBuff(p,2941)\n  d=b and b.duration or 0\n end\n if d>0 and d<=2.1 then\n  local wave=s.waves\n  if wave>0 then s.baited[wave]=TensorReactions_CurrentCombatTimer+d end\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"5a5e2a85-3e25-8723-a6cc-14b591e31b10",
								true,
							},
							
							{
								"1dd27493-cc12-3703-9725-5fbfc6eb23a9",
								true,
							},
						},
						name = "[State] Zeless - Brand 5 Bait Recovery",
						uuid = "62a56f62-5631-813b-80a3-c4aadacbc409",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "5a5e2a85-3e25-8723-a6cc-14b591e31b10",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						conditionLua = "return eventArgs.buffID==2941",
						dequeueIfLuaFalse = true,
						eventArgType = 2,
						eventBuffID = 2941,
						name = "Vulnerability event 2941",
						uuid = "1dd27493-cc12-3703-9725-5fbfc6eb23a9",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			eventType = 8,
			name = "[State] Zeless - Brand 5 Bait Recovery",
			timeout = 2,
			uuid = "08648bae-b3a6-9c12-9519-56f7f1906bdc",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local w=data.zeless_cut5_plan;w.state.called[w.key]=true;AnyoneCore.Shotcall(w.text,true,4,false);self.used=true",
						conditions = 
						{
							
							{
								"e98067ec-4f22-9695-8fc6-37c7284bf371",
								true,
							},
							
							{
								"a35dc49f-c88c-3880-90e8-fc91dcddba57",
								true,
							},
						},
						name = "[Call] Zeless - Brand 5 Cut Sequence",
						uuid = "99e378c0-dbad-1f43-b8fd-6d6a0a40ebc5",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "e98067ec-4f22-9695-8fc6-37c7284bf371",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.zeless_cut5;local p=TensorCore.mGetPlayer()\nif data.zeless_cut_mode~=5 or not s or not p or not p.incombat then return false end\nlocal now=TensorReactions_CurrentCombatTimer\nif now<s.started or now-s.started>90 then data.zeless_cut5=nil;return false end\nlocal n\nfor id=3268,3275 do if TensorCore.getBuff(p,id) then n=id<=3271 and id-3267 or id-3271;break end end\nif n then s.number=n end\nn=s.number\nif not n then return false end\nfor _,e in pairs(TensorCore.entityList('contentid=11394')) do\n local b=TensorCore.getBuff(e,2397)\n if b and b.stacks>=450 and b.stacks<=457 then\n  if not s.lasers[e.id] then s.lasers[e.id]={number=(b.stacks-450)%4+1,blue=b.stacks>=454,x=e.pos.x,z=e.pos.z} end\n end\nend\nlocal k=s.cuts;local wave=s.waves\nif k>=8 then return false end\nlocal color\nif s.firstBlue~=nil then\n local blue=k<4 and s.firstBlue or k>=4 and not s.firstBlue\n color=blue and 'blue ' or 'red '\nend\nlocal vuln=TensorCore.getBuff(p,2941)\nlocal safe=not vuln or vuln.duration<=0\nlocal recovered=wave>0 and s.baited[wave]~=nil and now>=s.baited[wave]\nlocal key;local text\nif k==4 and not s.called['bait2'] then key='bait2';text=(n==1 or n==2) and 'Bait ward 2, then puddles' or 'Bait puddles'\nelseif k==6 and (n==3 or n==4) and not s.called['bait3'] then key='bait3';text='Bait ward 3'\nelseif safe then\n local cut=false\n if n==1 then cut=(k==0 and TensorCore.getBuff(p,3272)~=nil) or (k==4 and wave>=2 and recovered)\n elseif n==2 then cut=k==1 or k==6\n elseif n==3 then cut=(k==2 and wave==1 and recovered) or (k==5 and wave>=3 and recovered)\n elseif n==4 then cut=k==3 or k==7 end\n if cut then key='cut:'..k;text='Cut '..(color or '')..n..' now'\n elseif n==4 and recovered and ((wave==1 and k>=1 and k<3) or (wave>=3 and k>=5 and k<7)) then key='move:'..wave;text='Move for '..(color or '')..'4' end\nend\nif not key or s.called[key] then return false end\ndata.zeless_cut5_plan={state=s,key=key,text=text}\nreturn true",
						name = "Own Brand 5 step",
						uuid = "a35dc49f-c88c-3880-90e8-fc91dcddba57",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			name = "[Call] Zeless - Brand 5 Cut Sequence",
			throttleTime = 200,
			timeout = 2,
			uuid = "ffbcad46-5efd-0fb7-ac6e-826a3a05f335",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local w=data.zeless_mirror_move_plan;local s=w.state\ns.done[w.stage]=true;s.groups[w.stage]=w.sources\nlocal shapes={};s.stageShapes[w.stage]=shapes\nlocal p,q=w.player,w.goal;local d=TensorCore.getStaticDrawer(0xFF66FF99,3)\nlocal circle=d:addTimedCircle(w.ms,q.x,q.y+.08,q.z,1,0,false,true)\nif circle then shapes[#shapes+1]=circle end\nlocal dist=TensorCore.getDistance2d(p.pos,q)\nif dist>1 then\n local arrow=d:addTimedArrow(w.ms,p.pos.x,p.pos.y+.08,p.pos.z,TensorCore.getHeadingToTarget(p.pos,q),math.max(.1,dist-1),.7,1,1.5,0,false)\n if arrow then shapes[#shapes+1]=arrow end\nend\nAnyoneCore.Shotcall(w.stage==1 and 'First color clear, dodge mirrors' or 'Second color clear, dodge mirrors',true,4,false)\nself.used=true",
						conditions = 
						{
							
							{
								"51c0240f-5ce7-35e2-96e7-d8a68015537b",
								true,
							},
							
							{
								"ec61d585-07d6-d979-aff7-95a94e55e501",
								true,
							},
						},
						name = "[Guide] Zeless - Brand 2 Mirror Dodge",
						uuid = "6f2dbed1-8d34-7187-8f78-ba3ecc29797c",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "51c0240f-5ce7-35e2-96e7-d8a68015537b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nif data.zeless_cut_mode~=2 or not p or not p.incombat then return false end\nlocal now=TensorReactions_CurrentCombatTimer\nlocal s=data.zeless_mirror_moves\nif not s or now<s.started or now-s.started>75 then\n s={started=now,lasers={},done={},stageShapes={},groups={}};data.zeless_mirror_moves=s\n function s.unsafe(x,z,fonts)\n  for _,q in ipairs(fonts) do\n   local dx,dz=x-q.x,z-q.z\n   local f=dx*math.sin(q.h)+dz*math.cos(q.h)\n   local side=dx*math.cos(q.h)-dz*math.sin(q.h)\n   if f>=-100 and f<=100 and math.abs(side)<5.75 then return true end\n  end\n  return false\n end\n function s.clearPath(px,pz,x,z,lasers)\n  for _,q in ipairs(lasers) do\n   local c,si=math.cos(q.h),math.sin(q.h)\n   local r0=(px-q.x)*c-(pz-q.z)*si\n   local r1=(x-q.x)*c-(z-q.z)*si\n   if math.abs(r1)<.6 or r0*r1<0 then return false end\n  end\n  return true\n end\nend\nfor _,e in pairs(TensorCore.entityList('contentid=11394')) do\n local b=TensorCore.getBuff(e,2397)\n if b and b.stacks>=450 and b.stacks<=457 and not s.lasers[e.id] then s.lasers[e.id]=b.stacks end\nend\nlocal total,redGone,blueGone=0,0,0\nlocal remaining={}\nfor id,stack in pairs(s.lasers) do\n total=total+1\n local e=TensorCore.mGetEntity(id);local b=e and TensorCore.getBuff(e,2397)\n if b and b.stacks==stack then remaining[#remaining+1]={x=e.pos.x,z=e.pos.z,h=e.pos.h}\n elseif stack<=453 then redGone=redGone+1 else blueGone=blueGone+1 end\nend\nif total~=8 then return false end\nlocal stage\nif redGone==4 and blueGone==4 then stage=2 elseif redGone==4 or blueGone==4 then stage=1 end\nif not stage or s.done[stage] then return false end\nlocal mirrors=data.zeless_mirrors\nif not mirrors or mirrors.clock~='combat' then return false end\nif not s.firstDeadline then for _,q in pairs(mirrors.fonts) do s.firstDeadline=math.min(s.firstDeadline or math.huge,q.deadline) end end\nif not s.firstDeadline then return false end\nlocal fonts={};local deadline=math.huge;local sources={}\nfor id,q in pairs(mirrors.fonts) do\n local first=q.deadline<=s.firstDeadline+.6\n if (stage==1 and first or stage==2 and not first) and q.deadline>now then\n  fonts[#fonts+1]=q;sources[id]=true;deadline=math.min(deadline,q.deadline)\n end\nend\nif #fonts==0 then return false end\nif stage==1 and not s.unsafe(p.pos.x,p.pos.z,fonts) then s.done[stage]=true;return false end\n-- Keep the route within the arena, off remaining lines, and outside the full-width mirror beams.\nlocal best=math.huge;local goal\nfor x=275,303,1 do for z=-124,-86,1 do\n local distance=(x-p.pos.x)^2+(z-p.pos.z)^2\n if distance<best and not s.unsafe(x,z,fonts) and s.clearPath(p.pos.x,p.pos.z,x,z,remaining) then\n  best=distance;goal={x=x,y=p.pos.y,z=z}\n end\nend end\nif not goal then return false end\ndata.zeless_mirror_move_plan={state=s,stage=stage,player=p,goal=goal,sources=sources,ms=math.max(1,math.min(10000,(deadline-now)*1000))}\nreturn true",
						name = "Own mirror lane unsafe",
						uuid = "ec61d585-07d6-d979-aff7-95a94e55e501",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			name = "[Guide] Zeless - Brand 2 Mirror Dodge",
			throttleTime = 200,
			timeout = 2,
			uuid = "d4fa98a8-4323-7951-9eec-26c73f72abcd",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.zeless_mirror_moves\nif s then for stage,ids in pairs(s.groups) do\n if ids[eventArgs.entityID] then\n  for _,shape in ipairs(s.stageShapes[stage] or {}) do Argus.deleteTimedShape(shape) end\n  s.stageShapes[stage]=nil;s.groups[stage]=nil\n end\nend end\nself.used=true",
						conditions = 
						{
							
							{
								"b10a5283-539f-d027-a798-b609624dc46e",
								true,
							},
							
							{
								"0c8ee1a3-0907-4679-8c83-8061f2309950",
								true,
							},
						},
						name = "[State] Zeless - Clear Resolved Mirror Guidance",
						uuid = "55c142ab-5264-c0aa-bd74-159ec2d7905a",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "b10a5283-539f-d027-a798-b609624dc46e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Mirror damage",
						spellIDList = 
						{
							29862,
							30401,
						},
						uuid = "0c8ee1a3-0907-4679-8c83-8061f2309950",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			eventType = 2,
			name = "[State] Zeless - Clear Resolved Mirror Guidance",
			timeout = 2,
			uuid = "4602f580-4370-5588-86b3-38d0e6e69bf8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local beams=eventArgs.oldData and eventArgs.oldData.zeless_beacon_lines\nif beams then for _,line in pairs(beams.lines) do if line.shape then Argus.deleteTimedShape(line.shape) end end end\nlocal highlight=eventArgs.oldData and eventArgs.oldData.zeless_cut_highlight\nif highlight and highlight.shape then Argus.deleteTimedShape(highlight.shape) end\nlocal s=eventArgs.oldData and eventArgs.oldData.zeless_mirror_moves\nif s then for _,shapes in pairs(s.stageShapes) do for _,id in ipairs(shapes) do Argus.deleteTimedShape(id) end end end\nself.used=true\nlocal prediction=_G.JacobZelessPortalPredictions\nif prediction then\n for _,id in ipairs(prediction.mirrorGuideShapes or {}) do Argus.deleteTimedShape(id) end\n prediction.mirrorGuideShapes=nil;prediction.mirrorFonts=nil;prediction.mirrorGuideShown=nil\nend\n",
						conditions = 
						{
							
							{
								"4803aa24-0ecc-09f9-b273-ccacdbc73d30",
								true,
							},
						},
						name = "[State] Zeless - Clear Mirror Guidance on Wipe",
						uuid = "dc26f23e-8715-d5b4-9590-2f830751825e",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "4803aa24-0ecc-09f9-b273-ccacdbc73d30",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			eventType = 9,
			name = "[State] Zeless - Clear Mirror Guidance on Wipe",
			timeout = 2,
			uuid = "3d46ecc0-3cf0-8053-869b-b9343dffac86",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.zeless_cut_highlight;if s and s.shape then Argus.deleteTimedShape(s.shape) end;data.zeless_cut_highlight=nil;self.used=true",
						conditions = 
						{
							
							{
								"0cbd8cc0-f915-4697-b4b7-446e85e7cce5",
								true,
							},
							
							{
								"c0ba4233-e75f-ad95-a56d-0113fa44f362",
								true,
							},
						},
						name = "[State] Zeless - Clear Cut Line Highlight",
						uuid = "495addde-5f86-7228-8beb-f4c1383ddbed",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "0cbd8cc0-f915-4697-b4b7-446e85e7cce5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.zeless_cut_highlight\nif not s then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or not p.incombat or p.hp.current<=0 or data.zeless_cut_mode~=2 then return true end\nlocal e=TensorCore.mGetEntity(s.entityID);local b=e and TensorCore.getBuff(e,2397)\nreturn not b or b.stacks~=s.stack",
						name = "Line cut or mechanic ended",
						uuid = "c0ba4233-e75f-ad95-a56d-0113fa44f362",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			name = "[State] Zeless - Clear Cut Line Highlight",
			throttleTime = 100,
			timeout = 2,
			uuid = "d374768c-1aa6-6b13-8a20-48cd3f4d21f0",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local now=TensorReactions_CurrentCombatTimer\nlocal targets={}\nfor _,e in pairs(TensorCore.getEntityGroupList('Party') or {}) do\n local b=TensorCore.getBuff(e,2941)\n if e.hp.current>0 and b and b.duration>0 then targets[#targets+1]={id=e.id,remaining=b.duration} end\nend\nif #targets~=2 then return end\n-- The first jump's vulnerability was applied first and has less time remaining.\ntable.sort(targets,function(a,b) return a.remaining<b.remaining end)\nlocal old=data.zeless_beacon_lines\nif old then for _,q in pairs(old.lines) do if q.shape then Argus.deleteTimedShape(q.shape) end end end\ndata.zeless_beacon_lines={bossID=eventArgs.entityID,finish=now+eventArgs.channelTimeMax+4,index=1,targets={targets[1].id,targets[2].id},lines={}}\n-- One countdown per beam, following its marked target. Native hit events\n-- continue to own line cleanup; no per-frame countdown recreation.\nlocal firstMs=(eventArgs.channelTimeMax+1.2)*1000\nfor i=1,2 do\n local id=targets[i].id\n local pos=setmetatable({entityID=id},{__index=function(t,k)\n  local e=TensorCore.mGetEntity(t.entityID)\n  if not e then return 0 end\n  if k=='x' then return e.pos.x elseif k=='y' then return e.pos.y+2 elseif k=='z' then return e.pos.z end\n end})\n AnyoneCore.addWorldTextCountdown(firstMs+(i-1)*1900,pos,0xFFFFFFFF,true,1.2)\nend\nself.used=true",
						conditions = 
						{
							
							{
								"f96dffba-5412-94d5-ba45-88ea55587b17",
								true,
							},
							
							{
								"5ed75267-5776-90f4-9720-20713c81d466",
								true,
							},
						},
						name = "[State] Zeless - Blessed Beacon Lines Start",
						uuid = "14857415-5d77-71c2-a30d-e1d8f9bdce25",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "f96dffba-5412-94d5-ba45-88ea55587b17",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 2,
						eventSpellID = 29875,
						name = "Blessed Beacon",
						uuid = "5ed75267-5776-90f4-9720-20713c81d466",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			eventType = 3,
			name = "[State] Zeless - Blessed Beacon Lines Start",
			timeout = 2,
			uuid = "bfa53d6f-cca9-bfbc-9133-e1a99bab75b4",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.zeless_beacon_lines\nlocal p=TensorCore.mGetPlayer();local boss=TensorCore.mGetEntity(s.bossID)\nlocal now=TensorReactions_CurrentCombatTimer\nif not p or not p.incombat or not boss or now>=s.finish or s.index>2 then\n for _,line in pairs(s.lines) do if line.shape then Argus.deleteTimedShape(line.shape) end end\n data.zeless_beacon_lines=nil;self.used=true;return\nend\nlocal party=TensorCore.getEntityGroupList('Party') or {}\nlocal ms=math.max(1,(s.finish-now)*1000)\nfor i=s.index,2 do\n local target=TensorCore.mGetEntity(s.targets[i]);local old=s.lines[i]\n if target and target.hp.current>0 and TensorCore.getBuff(target,2941) then\n  local dx,dz=target.pos.x-boss.pos.x,target.pos.z-boss.pos.z\n  local distance=math.sqrt(dx*dx+dz*dz);local covered=false\n  if distance>.1 then\n   local ux,uz=dx/distance,dz/distance\n   for _,other in pairs(party) do\n    if other.id~=target.id and other.hp.current>0 and not TensorCore.getBuff(other,2941) then\n     local ox,oz=other.pos.x-boss.pos.x,other.pos.z-boss.pos.z\n     local ahead=ox*ux+oz*uz;local side=ox*uz-oz*ux\n     if ahead>0 and ahead<distance and math.abs(side)<=4 then covered=true;break end\n    end\n   end\n  end\n  local d=TensorCore.getStaticDrawer(covered and 0x5033FF66 or 0x503333FF,2)\n  if not old then\n   local shape=d:addTimedRectOnEnt(ms,boss.id,65,8,target.id,0,true,false,true,0,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY)\n   s.lines[i]={shape=shape,covered=covered}\n  elseif old.covered~=covered then\n   if old.shape then d:updateTimedRectOnEnt(old.shape,ms,boss.id,65,8,target.id,0,true,false,true,0,false,Argus2.RenderFlags.FLAG_RENDER_OVERLAY) end\n   old.covered=covered\n  end\n elseif old and old.shape then\n  Argus.deleteTimedShape(old.shape);s.lines[i]=nil\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"a30316dc-9444-ef63-bb84-17e0e8757dff",
								true,
							},
							
							{
								"5744e001-f312-a076-96e2-31986d4e0d47",
								true,
							},
						},
						name = "[Draw] Zeless - Blessed Beacon Cover Safety",
						uuid = "b2aeef6c-1aff-125d-867d-bc1f4458c0d2",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "a30316dc-9444-ef63-bb84-17e0e8757dff",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return data.zeless_beacon_lines~=nil",
						name = "Beacon lines active",
						uuid = "5744e001-f312-a076-96e2-31986d4e0d47",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			name = "[Draw] Zeless - Blessed Beacon Cover Safety",
			throttleTime = 100,
			timeout = 2,
			uuid = "f8f44e3e-b44b-7825-9b27-754d146c756f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.zeless_beacon_lines\nif s then\n local line=s.lines[s.index]\n if line and line.shape then Argus.deleteTimedShape(line.shape) end\n s.lines[s.index]=nil;s.index=s.index+1\n if s.index>2 then\n  for _,q in pairs(s.lines) do if q.shape then Argus.deleteTimedShape(q.shape) end end\n  data.zeless_beacon_lines=nil\n end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"fc94163c-dc58-bd31-a3ea-f7edcb931ef4",
								true,
							},
							
							{
								"7fdb0ba5-16b4-e100-ab9f-c93c80a4f1a8",
								true,
							},
						},
						name = "[State] Zeless - Blessed Beacon Cleave Resolution",
						uuid = "fbc9d230-1b4e-258c-8fdc-3405bbf8884a",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "map",
						uuid = "fc94163c-dc58-bd31-a3ea-f7edcb931ef4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Beacon cleave",
						spellIDList = 
						{
							29876,
							29877,
							30408,
							30409,
						},
						uuid = "7fdb0ba5-16b4-e100-ab9f-c93c80a4f1a8",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			eventType = 2,
			name = "[State] Zeless - Blessed Beacon Cleave Resolution",
			timeout = 2,
			uuid = "a80699bc-824f-3562-a2f5-bc79afd1a3ad",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if not SildihnZelessMirrorPreferences then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[Sildihn.ZelessMirrors.lua]]\n local C={quadrant=1,enabled=true}\n if FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)=='table' then\n   if type(saved.quadrant)=='number' and saved.quadrant>=1 and saved.quadrant<=5 and saved.quadrant%1==0 then C.quadrant=saved.quadrant end\n   if type(saved.enabled)=='boolean' then C.enabled=saved.enabled end\n  end\n end\n function C.save()\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(path,{quadrant=C.quadrant,enabled=C.enabled})\n end\n SildihnZelessMirrorPreferences=C;C.save()\nend\nlocal s=_G.JacobZelessPortalPredictions\nlocal p=TensorCore.mGetPlayer()\nlocal now=GUI:GetTime()\nif not p or not p.incombat or not SildihnZelessMirrorPreferences.enabled or not s or not s.mirrorFonts then self.used=true;return end\nlocal fonts={};local deadline=math.huge\nfor _,q in pairs(s.mirrorFonts) do\n if q.deadline>now then fonts[#fonts+1]=q;deadline=math.min(deadline,q.deadline) end\nend\nif #fonts~=3 then return end\nlocal cells={}\nfor _,x in ipairs({279,289,299}) do for _,z in ipairs({-120,-110,-100,-90}) do\n local safe=true\n for _,q in ipairs(fonts) do\n  local side=(x-q.x)*math.cos(q.h)-(z-q.z)*math.sin(q.h)\n  if math.abs(side)<5.75 then safe=false;break end\n end\n if safe then cells[#cells+1]={x=x,y=p.pos.y,z=z} end\nend end\n-- Full geometry must establish exactly four tiles before issuing a destination.\nif #cells~=4 then return end\nlocal minX,maxX,minZ,maxZ=math.huge,-math.huge,math.huge,-math.huge\nfor _,q in ipairs(cells) do minX=math.min(minX,q.x);maxX=math.max(maxX,q.x);minZ=math.min(minZ,q.z);maxZ=math.max(maxZ,q.z) end\nlocal role=SildihnZelessMirrorPreferences.quadrant\nif role==1 then\n local j=p.job\n if j==19 or j==21 or j==32 or j==37 then role=2\n elseif j==24 or j==28 or j==33 or j==40 then role=4\n elseif j==20 or j==22 or j==30 or j==34 or j==39 or j==41 then role=3\n else role=5 end\nend\nlocal q={x=(role==2 or role==4) and minX or maxX,y=p.pos.y,z=(role==2 or role==3) and minZ or maxZ}\nlocal exists=false\nfor _,c in ipairs(cells) do if c.x==q.x and c.z==q.z then exists=true;break end end\nif not exists then return end\nlocal ms=math.max(1,(deadline-now)*1000)\nlocal d=TensorCore.getStaticDrawer(0xFF66FF99,2)\ns.mirrorGuideShapes={}\nlocal id=d:addTimedCircle(ms,q.x,q.y+.05,q.z,.7,0,false,true)\nif id then s.mirrorGuideShapes[#s.mirrorGuideShapes+1]=id end\nlocal distance=TensorCore.getDistance2d(p.pos,q)\nif distance>1 then\n id=d:addTimedArrow(ms,p.pos.x,p.pos.y+.05,p.pos.z,TensorCore.getHeadingToTarget(p.pos,q),math.max(.1,distance-1),.7,1,1.3,0,false)\n if id then s.mirrorGuideShapes[#s.mirrorGuideShapes+1]=id end\nend\nAnyoneCore.addWorldTextCountdown(ms,{x=q.x,y=q.y+1,z=q.z},0xFFFFFFFF,true,1)\ns.mirrorGuideShown=true\nAnyoneCore.Shotcall('Your safe tile, spread',true,4,false)\nself.used=true",
						conditions = 
						{
							
							{
								"71e5c6b0-2984-4ebd-9e4f-237dfedd1f5c",
								true,
							},
							
							{
								"6b0f924c-6406-5e32-9fb0-3a56a3dbc834",
								true,
							},
						},
						name = "Assigned safe tile and arrow",
						uuid = "93363bb0-a543-65db-a46e-8ef391b3c6df",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sil’dihn",
						uuid = "71e5c6b0-2984-4ebd-9e4f-237dfedd1f5c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=_G.JacobZelessPortalPredictions\nreturn s~=nil and s.mirrorFonts~=nil and not s.mirrorGuideShown and GUI:GetTime()<s.expires",
						dequeueIfLuaFalse = true,
						name = "Second mirror predictions ready",
						uuid = "6b0f924c-6406-5e32-9fb0-3a56a3dbc834",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Zeless Gah",
			name = "[Guide] Zeless - Second mirrors four safe tiles",
			throttleTime = 250,
			timeout = 2,
			uuid = "71f6c90c-0c4d-c6e2-9815-aae44952f003",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Sildihn criterion",
			name = "Mitigations",
			uuid = "8ab549b1-ca24-e496-b666-f216fac675c7",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Sildihn criterion/Mitigations",
			name = "Trash",
			uuid = "02e9d44f-a5e9-3854-92c6-eab00c8efe59",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						actionID = 25751,
						conditions = 
						{
							
							{
								"bdeeeba0-b959-608a-bf66-81b24541c8ed",
								true,
							},
							
							{
								"11f7cac0-568b-ebc1-943b-644a99f2999d",
								true,
							},
							
							{
								"c235d0be-c8c1-d03f-8762-1feb32a6062d",
								true,
							},
							
							{
								"e5795190-c1af-758d-a7dc-b4f68a9136c2",
								true,
							},
							
							{
								"acee9356-d517-f1ff-9214-e1406997ab86",
								true,
							},
							
							{
								"1cad0d96-0225-a1a1-9381-7788546e2a97",
								true,
							},
							
							{
								"399d31a2-9203-7f22-ac67-4748d1dc6515",
								true,
							},
							
							{
								"02a25d4a-69fa-454c-8043-692b5824e619",
								true,
							},
						},
						endIfUsed = true,
						name = "Bloodwhetting",
						uuid = "a64d5f83-176d-f1cc-b6bd-906ef7a975a7",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						actionID = 25746,
						conditions = 
						{
							
							{
								"bdeeeba0-b959-608a-bf66-81b24541c8ed",
								true,
							},
							
							{
								"11f7cac0-568b-ebc1-943b-644a99f2999d",
								true,
							},
							
							{
								"c235d0be-c8c1-d03f-8762-1feb32a6062d",
								true,
							},
							
							{
								"e5795190-c1af-758d-a7dc-b4f68a9136c2",
								true,
							},
							
							{
								"acee9356-d517-f1ff-9214-e1406997ab86",
								true,
							},
							
							{
								"1cad0d96-0225-a1a1-9381-7788546e2a97",
								true,
							},
							
							{
								"9158d4e1-a876-7c46-b759-dd7fe6f9a22b",
								true,
							},
							
							{
								"f9d1f1ee-f8e4-e629-ba67-190b8d98c33a",
								true,
							},
						},
						endIfUsed = true,
						name = "Holy Sheltron",
						uuid = "0fcf8e95-0432-fd4e-aed2-847e87c70306",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						actionID = 25758,
						conditions = 
						{
							
							{
								"bdeeeba0-b959-608a-bf66-81b24541c8ed",
								true,
							},
							
							{
								"11f7cac0-568b-ebc1-943b-644a99f2999d",
								true,
							},
							
							{
								"c235d0be-c8c1-d03f-8762-1feb32a6062d",
								true,
							},
							
							{
								"e5795190-c1af-758d-a7dc-b4f68a9136c2",
								true,
							},
							
							{
								"acee9356-d517-f1ff-9214-e1406997ab86",
								true,
							},
							
							{
								"1cad0d96-0225-a1a1-9381-7788546e2a97",
								true,
							},
							
							{
								"0e0c03cd-c85f-9c4b-ad22-554a94a0853f",
								true,
							},
							
							{
								"3a9b33f5-f417-1f68-9150-f4c5ea934924",
								true,
							},
						},
						endIfUsed = true,
						name = "Heart of Corundum",
						uuid = "b86495d0-fd76-cd94-9e94-5b600bea97ef",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						actionID = 7393,
						conditions = 
						{
							
							{
								"bdeeeba0-b959-608a-bf66-81b24541c8ed",
								true,
							},
							
							{
								"11f7cac0-568b-ebc1-943b-644a99f2999d",
								true,
							},
							
							{
								"c235d0be-c8c1-d03f-8762-1feb32a6062d",
								true,
							},
							
							{
								"e5795190-c1af-758d-a7dc-b4f68a9136c2",
								true,
							},
							
							{
								"acee9356-d517-f1ff-9214-e1406997ab86",
								true,
							},
							
							{
								"1cad0d96-0225-a1a1-9381-7788546e2a97",
								true,
							},
							
							{
								"8e96a8db-7a0d-bb4e-b1da-1173d73e78cf",
								true,
							},
							
							{
								"45520cda-0ff3-3e38-b9eb-a44393cd57c7",
								true,
							},
						},
						endIfUsed = true,
						name = "The Blackest Night",
						uuid = "2e38720a-80a2-11d3-b17d-567f33cf933f",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						actionID = 7531,
						conditions = 
						{
							
							{
								"bdeeeba0-b959-608a-bf66-81b24541c8ed",
								true,
							},
							
							{
								"11f7cac0-568b-ebc1-943b-644a99f2999d",
								true,
							},
							
							{
								"c235d0be-c8c1-d03f-8762-1feb32a6062d",
								true,
							},
							
							{
								"e5795190-c1af-758d-a7dc-b4f68a9136c2",
								true,
							},
							
							{
								"acee9356-d517-f1ff-9214-e1406997ab86",
								true,
							},
							
							{
								"1cad0d96-0225-a1a1-9381-7788546e2a97",
								true,
							},
							
							{
								"641cebd7-d04a-0022-8b91-9bd0be3a6ac4",
								true,
							},
							
							{
								"2028974e-0705-0b40-ada6-3987070872b3",
								true,
							},
						},
						endIfUsed = true,
						uuid = "7c4b19c2-77e6-c937-9f4e-bc3cba8fb88a",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1076,
						},
						name = "Savage map",
						uuid = "bdeeeba0-b959-608a-bf66-81b24541c8ed",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							19,
							21,
							32,
							37,
						},
						name = "Tank jobs",
						uuid = "11f7cac0-568b-ebc1-943b-644a99f2999d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "In combat",
						uuid = "c235d0be-c8c1-d03f-8762-1feb32a6062d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						buffCheckType = 6,
						buffIDList = 
						{
							1191,
							74,
							747,
							912,
							1834,
							3829,
							3835,
							3832,
							3838,
							82,
							409,
							810,
							811,
							1836,
							2674,
							2675,
							2678,
							2679,
							2683,
							2684,
							1178,
						},
						category = "Self",
						name = "No defensive active",
						uuid = "e5795190-c1af-758d-a7dc-b4f68a9136c2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						comparator = 2,
						conditionType = 2,
						hpValue = 90,
						name = "HP below 90",
						uuid = "acee9356-d517-f1ff-9214-e1406997ab86",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=TensorCore.mGetEntity(eventArgs.detectionTargetID)\nlocal p=TensorCore.mGetPlayer()\nif not e or not p or not e.pos or not e.incombat or e.targetid~=p.id then return false end\nlocal c=e.contentid\nif c~=11506 and c~=11510 and c~=11511 and c~=11512 and c~=11513 and c~=11514 and c~=11515 and c~=11481 then return false end\nreturn TensorCore.getDistance2d(e.pos,p.pos)<=12",
						name = "Trash attacking me",
						uuid = "b1215aac-054c-6e57-9e5b-e4da4c39266c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Filter",
						conditions = 
						{
							
							{
								"b1215aac-054c-6e57-9e5b-e4da4c39266c",
								true,
							},
						},
						filterTargetType = "Enemy",
						name = "Two attacking trash",
						partyTargetNumber = 2,
						uuid = "1cad0d96-0225-a1a1-9381-7788546e2a97",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							21,
						},
						name = "Job 21",
						uuid = "399d31a2-9203-7f22-ac67-4748d1dc6515",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionID = 25751,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "Bloodwhetting ready",
						uuid = "02a25d4a-69fa-454c-8043-692b5824e619",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							19,
						},
						name = "Job 19",
						uuid = "9158d4e1-a876-7c46-b759-dd7fe6f9a22b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionID = 25746,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "Holy Sheltron ready",
						uuid = "f9d1f1ee-f8e4-e629-ba67-190b8d98c33a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							37,
						},
						name = "Job 37",
						uuid = "0e0c03cd-c85f-9c4b-ad22-554a94a0853f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionID = 25758,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "Heart of Corundum ready",
						uuid = "3a9b33f5-f417-1f68-9150-f4c5ea934924",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							32,
						},
						name = "Job 32",
						uuid = "8e96a8db-7a0d-bb4e-b1da-1173d73e78cf",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionID = 7393,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "The Blackest Night ready",
						uuid = "45520cda-0ff3-3e38-b9eb-a44393cd57c7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionID = 7531,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "Rampart ready",
						uuid = "641cebd7-d04a-0022-8b91-9bd0be3a6ac4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						comparator = 2,
						conditionType = 2,
						hpValue = 80,
						name = "HP below 80",
						uuid = "2028974e-0705-0b40-ada6-3987070872b3",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Trash",
			name = "[Mit] Savage trash - Tank pack pressure",
			throttleTime = 1000,
			timeout = 1,
			uuid = "a584111e-2775-8ac7-aaca-7afdf574b0e4",
			version = 2,
		},
		inheritedIndex = 85,
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						actionID = 25751,
						conditions = 
						{
							
							{
								"ee21120f-5991-e694-b973-7690f7103bc3",
								true,
							},
							
							{
								"e1d4e02e-c77e-5ae3-ad58-2232544af1da",
								true,
							},
							
							{
								"8b7ac031-d08d-3ea1-9758-a8f480185d11",
								true,
							},
							
							{
								"5d5d0322-930d-d0ec-89a5-2b52fac3ecb0",
								true,
							},
							
							{
								"77a4a4ba-1abc-d868-948c-230ad6604500",
								true,
							},
							
							{
								"0c86c848-3671-ff1b-aa28-2b1bf7caf308",
								true,
							},
							
							{
								"64ae6ae8-ce74-1881-b5a5-631da5f6e6cd",
								true,
							},
							
							{
								"1367999c-2435-aa28-814b-6597f847ee86",
								true,
							},
						},
						endIfUsed = true,
						name = "Bloodwhetting",
						uuid = "3c2a763b-38b6-8275-9c42-c0bedf3bc855",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						actionID = 25746,
						conditions = 
						{
							
							{
								"ee21120f-5991-e694-b973-7690f7103bc3",
								true,
							},
							
							{
								"e1d4e02e-c77e-5ae3-ad58-2232544af1da",
								true,
							},
							
							{
								"8b7ac031-d08d-3ea1-9758-a8f480185d11",
								true,
							},
							
							{
								"5d5d0322-930d-d0ec-89a5-2b52fac3ecb0",
								true,
							},
							
							{
								"77a4a4ba-1abc-d868-948c-230ad6604500",
								true,
							},
							
							{
								"0c86c848-3671-ff1b-aa28-2b1bf7caf308",
								true,
							},
							
							{
								"cf4fbf36-a01c-bffe-ad45-0e570a2a5415",
								true,
							},
							
							{
								"f516dc13-d35c-58ac-a47e-c43cbbd5a917",
								true,
							},
						},
						endIfUsed = true,
						name = "Holy Sheltron",
						uuid = "705864a1-206f-8ced-b10d-1de6ea751166",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						actionID = 25758,
						conditions = 
						{
							
							{
								"ee21120f-5991-e694-b973-7690f7103bc3",
								true,
							},
							
							{
								"e1d4e02e-c77e-5ae3-ad58-2232544af1da",
								true,
							},
							
							{
								"8b7ac031-d08d-3ea1-9758-a8f480185d11",
								true,
							},
							
							{
								"5d5d0322-930d-d0ec-89a5-2b52fac3ecb0",
								true,
							},
							
							{
								"77a4a4ba-1abc-d868-948c-230ad6604500",
								true,
							},
							
							{
								"0c86c848-3671-ff1b-aa28-2b1bf7caf308",
								true,
							},
							
							{
								"c7e47bf5-5462-20a3-b17d-944b556e2e37",
								true,
							},
							
							{
								"e67d3300-0765-d771-9e41-20fa3a7bc788",
								true,
							},
						},
						endIfUsed = true,
						name = "Heart of Corundum",
						uuid = "c5ea41c4-b627-6353-b9d2-5c4972b08078",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						actionID = 7393,
						conditions = 
						{
							
							{
								"ee21120f-5991-e694-b973-7690f7103bc3",
								true,
							},
							
							{
								"e1d4e02e-c77e-5ae3-ad58-2232544af1da",
								true,
							},
							
							{
								"8b7ac031-d08d-3ea1-9758-a8f480185d11",
								true,
							},
							
							{
								"5d5d0322-930d-d0ec-89a5-2b52fac3ecb0",
								true,
							},
							
							{
								"77a4a4ba-1abc-d868-948c-230ad6604500",
								true,
							},
							
							{
								"0c86c848-3671-ff1b-aa28-2b1bf7caf308",
								true,
							},
							
							{
								"c736ce73-04c5-e061-b0a9-5a91d1cec78b",
								true,
							},
							
							{
								"b42d052a-03a6-0ea3-b282-a574a670b59d",
								true,
							},
						},
						endIfUsed = true,
						name = "The Blackest Night",
						uuid = "4e61ef55-d4e9-b7bc-b78b-4888d96479ec",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						actionID = 7531,
						conditions = 
						{
							
							{
								"ee21120f-5991-e694-b973-7690f7103bc3",
								true,
							},
							
							{
								"e1d4e02e-c77e-5ae3-ad58-2232544af1da",
								true,
							},
							
							{
								"8b7ac031-d08d-3ea1-9758-a8f480185d11",
								true,
							},
							
							{
								"5d5d0322-930d-d0ec-89a5-2b52fac3ecb0",
								true,
							},
							
							{
								"77a4a4ba-1abc-d868-948c-230ad6604500",
								true,
							},
							
							{
								"0c86c848-3671-ff1b-aa28-2b1bf7caf308",
								true,
							},
							
							{
								"8703a265-61e3-5156-acef-231435764461",
								true,
							},
						},
						endIfUsed = true,
						uuid = "3d58ec68-55be-d0d5-b978-9505ff73b2d3",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1076,
						},
						name = "Savage map",
						uuid = "ee21120f-5991-e694-b973-7690f7103bc3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							19,
							21,
							32,
							37,
						},
						name = "Tank jobs",
						uuid = "e1d4e02e-c77e-5ae3-ad58-2232544af1da",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "In combat",
						uuid = "8b7ac031-d08d-3ea1-9758-a8f480185d11",
						version = 3,
					},
				},
				
				{
					data = 
					{
						buffCheckType = 6,
						buffIDList = 
						{
							1191,
							74,
							747,
							912,
							1834,
							3829,
							3835,
							3832,
							3838,
							82,
							409,
							810,
							811,
							1836,
							2674,
							2675,
							2678,
							2679,
							2683,
							2684,
							1178,
						},
						category = "Self",
						name = "No defensive active",
						uuid = "5d5d0322-930d-d0ec-89a5-2b52fac3ecb0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Deracinator",
						spellIDList = 
						{
							31098,
						},
						uuid = "77a4a4ba-1abc-d868-948c-230ad6604500",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn p~=nil and eventArgs.targetID==p.id",
						name = "Buster targets me",
						uuid = "0c86c848-3671-ff1b-aa28-2b1bf7caf308",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							21,
						},
						name = "Job 21",
						uuid = "64ae6ae8-ce74-1881-b5a5-631da5f6e6cd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionID = 25751,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "Bloodwhetting ready",
						uuid = "1367999c-2435-aa28-814b-6597f847ee86",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							19,
						},
						name = "Job 19",
						uuid = "cf4fbf36-a01c-bffe-ad45-0e570a2a5415",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionID = 25746,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "Holy Sheltron ready",
						uuid = "f516dc13-d35c-58ac-a47e-c43cbbd5a917",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							37,
						},
						name = "Job 37",
						uuid = "c7e47bf5-5462-20a3-b17d-944b556e2e37",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionID = 25758,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "Heart of Corundum ready",
						uuid = "e67d3300-0765-d771-9e41-20fa3a7bc788",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							32,
						},
						name = "Job 32",
						uuid = "c736ce73-04c5-e061-b0a9-5a91d1cec78b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionID = 7393,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "The Blackest Night ready",
						uuid = "b42d052a-03a6-0ea3-b282-a574a670b59d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionID = 7531,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "Rampart ready",
						uuid = "8703a265-61e3-5156-acef-231435764461",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Trash",
			eventType = 3,
			name = "[Mit] Savage trash - Deracinator defense",
			timeout = 4,
			uuid = "59aa7d93-8615-fb7b-b444-5dba3e5b874c",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						actionID = 7535,
						conditions = 
						{
							
							{
								"842bd809-f266-7e75-892b-db18accca3a8",
								true,
							},
							
							{
								"8c2d278b-351b-2bd9-a64d-c74c2224eed2",
								true,
							},
							
							{
								"f93fc1b6-7cae-7eb2-8b12-53ca388e73f8",
								true,
							},
							
							{
								"9c6b6627-2127-ae16-924f-5c62b4039a17",
								true,
							},
							
							{
								"254e3c56-4dba-3a9d-9920-e9a301b4362f",
								true,
							},
							
							{
								"1a247973-65cc-b3eb-833f-0cb28b80e169",
								true,
							},
						},
						uuid = "67bdc4f8-1d2f-e32a-a235-a7133be77ada",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1076,
						},
						name = "Savage map",
						uuid = "842bd809-f266-7e75-892b-db18accca3a8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							19,
							21,
							32,
							37,
						},
						name = "Tank jobs",
						uuid = "8c2d278b-351b-2bd9-a64d-c74c2224eed2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "In combat",
						uuid = "f93fc1b6-7cae-7eb2-8b12-53ca388e73f8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Savage raidwides",
						spellIDList = 
						{
							31105,
							31107,
						},
						uuid = "9c6b6627-2127-ae16-924f-5c62b4039a17",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionID = 7535,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "Reprisal ready",
						uuid = "254e3c56-4dba-3a9d-9920-e9a301b4362f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal p=TensorCore.mGetPlayer()\nreturn e~=nil and p~=nil and TensorCore.getDistance2d(e.pos,p.pos)<=5+e.hitradius and not TensorCore.hasBuff(e,1193)",
						name = "Caster in Reprisal range",
						uuid = "1a247973-65cc-b3eb-833f-0cb28b80e169",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Trash",
			eventType = 3,
			name = "[Mit] Savage trash - Raidwide Reprisal",
			timeout = 4,
			uuid = "1c2d412d-7753-61bf-a5eb-f8eada531e47",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "ACR",
						actionID = 7560,
						conditions = 
						{
							
							{
								"9cc39a6c-d99b-4f20-9996-7b63d1763069",
								true,
							},
							
							{
								"3a1ef755-f931-6cce-ae55-6127596ebba3",
								true,
							},
							
							{
								"722568ab-72b7-7f71-b404-7ebe43a74f98",
								true,
							},
							
							{
								"239d4422-7381-bf03-8502-afb073b20d07",
								true,
							},
							
							{
								"1a1ea5be-736f-dacf-9b59-377a2867c00e",
								true,
							},
							
							{
								"fe52465f-da9c-7fd7-a8e5-c3b92ccac4f7",
								true,
							},
						},
						gVar = "ACR_TensorNuke4_Hotbar_Addle",
						name = "Request Addle",
						targetType = "Event Entity",
						uuid = "643893db-d840-be35-bc80-bf0bf5b8b52b",
						variableTogglesType = 2,
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "maps",
						uuid = "9cc39a6c-d99b-4f20-9996-7b63d1763069",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Unavoidable trash damage",
						spellIDList = 
						{
							31074,
							31098,
							31081,
							31105,
						},
						uuid = "3a1ef755-f931-6cce-ae55-6127596ebba3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "combat",
						uuid = "722568ab-72b7-7f71-b404-7ebe43a74f98",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal t=TensorCore.mGetTarget()\nif not e or not t or t.id~=e.id or e.castinginfo.channelingid~=eventArgs.spellID then return false end\nlocal remaining=e.castinginfo.casttime-e.castinginfo.channeltime\nreturn remaining>.3 and remaining<=5",
						name = "Live cast and selected source",
						uuid = "239d4422-7381-bf03-8502-afb073b20d07",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							25,
							27,
							35,
							42,
						},
						name = "jobs",
						uuid = "1a1ea5be-736f-dacf-9b59-377a2867c00e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionID = 7560,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "ready",
						uuid = "4f78dd16-dc18-8d0f-a421-a30b8b748a95",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e then return false end\nlocal b=TensorCore.getBuff(e,1203)\nreturn not b or b.duration<e.castinginfo.casttime-e.castinginfo.channeltime+.3",
						name = "needed",
						uuid = "fe52465f-da9c-7fd7-a8e5-c3b92ccac4f7",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Trash",
			eventType = 3,
			name = "[Mit] Trash raidwides - Caster Addle",
			timeout = 6,
			uuid = "8f938a0e-fe09-690b-8bd4-71b4ea1936f7",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						actionID = 7405,
						conditions = 
						{
							
							{
								"02f6ae3b-06e2-edeb-afca-a3285807ba93",
								true,
							},
							
							{
								"76b398f1-ce0e-4366-aec3-0ba1fd463aa2",
								true,
							},
							
							{
								"5b7532cc-2937-6818-b8f3-f29fdc07399d",
								true,
							},
							
							{
								"8b2b8c9c-5f35-cc00-b178-2d1f6c86bcce",
								true,
							},
							
							{
								"e910f7d8-14f8-30d9-bb36-4e231e60e218",
								true,
							},
							
							{
								"df99a315-2029-9132-b5a8-8a0a1444b50c",
								true,
							},
							
							{
								"738635a7-7cb6-6120-be53-1afc034474a9",
								true,
							},
						},
						uuid = "f7eeca52-f496-a082-b5df-5f52d83fd2a1",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "maps",
						uuid = "02f6ae3b-06e2-edeb-afca-a3285807ba93",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "raidwides",
						spellIDList = 
						{
							31081,
							31083,
							31105,
							31107,
						},
						uuid = "76b398f1-ce0e-4366-aec3-0ba1fd463aa2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "combat",
						uuid = "5b7532cc-2937-6818-b8f3-f29fdc07399d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or e.castinginfo.channelingid~=eventArgs.spellID then return false end\nlocal remain=e.castinginfo.casttime-e.castinginfo.channeltime\nreturn remain>0 and remain<=1.75",
						name = "window",
						uuid = "8b2b8c9c-5f35-cc00-b178-2d1f6c86bcce",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							23,
						},
						name = "jobs",
						uuid = "e910f7d8-14f8-30d9-bb36-4e231e60e218",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionID = 7405,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "ready",
						uuid = "df99a315-2029-9132-b5a8-8a0a1444b50c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not p or not e or TensorCore.getDistance2d(p.pos,e.pos)>30+e.hitradius then return false end\nlocal remain=e.castinginfo.casttime-e.castinginfo.channeltime+.3\nfor _,id in ipairs({1826,1934,1951}) do\n local b=TensorCore.getBuff(p,id)\n if b and b.duration>=remain then return false end\nend\nreturn true",
						name = "needed",
						uuid = "738635a7-7cb6-6120-be53-1afc034474a9",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Trash",
			eventType = 3,
			name = "[Mit] Trash raidwides - BRD Troubadour",
			uuid = "6eff6b44-e948-2263-9aaa-a3a1b3f9f7fa",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						actionID = 16889,
						conditions = 
						{
							
							{
								"9624f87f-115c-9bf2-804c-0ab22ff2f404",
								true,
							},
							
							{
								"a96d6f4b-c63a-8475-89d2-ce1e77950578",
								true,
							},
							
							{
								"96e2bc7c-58af-ff11-b3f4-29d15e769415",
								true,
							},
							
							{
								"9bc8b62d-ac38-903f-98f9-4f243450e4ec",
								true,
							},
							
							{
								"f7bdb877-0ac0-7e52-9b3a-1eefc9b2558d",
								true,
							},
							
							{
								"284c00b0-9a3f-1a07-a00c-6cebc2fd0d14",
								true,
							},
							
							{
								"13e9e410-b414-f22b-990f-16ec2566a60f",
								true,
							},
						},
						uuid = "71d0f10e-d630-5d56-8707-55f8cc75c474",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "maps",
						uuid = "9624f87f-115c-9bf2-804c-0ab22ff2f404",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "raidwides",
						spellIDList = 
						{
							31081,
							31083,
							31105,
							31107,
						},
						uuid = "a96d6f4b-c63a-8475-89d2-ce1e77950578",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "combat",
						uuid = "96e2bc7c-58af-ff11-b3f4-29d15e769415",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or e.castinginfo.channelingid~=eventArgs.spellID then return false end\nlocal remain=e.castinginfo.casttime-e.castinginfo.channeltime\nreturn remain>0 and remain<=1.75",
						name = "window",
						uuid = "9bc8b62d-ac38-903f-98f9-4f243450e4ec",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							31,
						},
						name = "jobs",
						uuid = "f7bdb877-0ac0-7e52-9b3a-1eefc9b2558d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionID = 16889,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "ready",
						uuid = "284c00b0-9a3f-1a07-a00c-6cebc2fd0d14",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not p or not e or TensorCore.getDistance2d(p.pos,e.pos)>30+e.hitradius then return false end\nlocal remain=e.castinginfo.casttime-e.castinginfo.channeltime+.3\nfor _,id in ipairs({1826,1934,1951}) do\n local b=TensorCore.getBuff(p,id)\n if b and b.duration>=remain then return false end\nend\nreturn true",
						name = "needed",
						uuid = "13e9e410-b414-f22b-990f-16ec2566a60f",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Trash",
			eventType = 3,
			name = "[Mit] Trash raidwides - MCH Tactician",
			uuid = "42737c11-ed71-cb00-995e-5b1b3cb43226",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						actionID = 16012,
						conditions = 
						{
							
							{
								"118ac649-8a51-f8ee-add8-7782806f1cd4",
								true,
							},
							
							{
								"7b413ea1-639c-552d-aabc-6ecc80ea891b",
								true,
							},
							
							{
								"c85a757a-3279-3ba8-8dc4-cb6aa2933bb8",
								true,
							},
							
							{
								"62eceb50-d40a-dca6-acde-dc620dee8335",
								true,
							},
							
							{
								"e6d367d2-d8ad-428a-919b-26db1f9c12b9",
								true,
							},
							
							{
								"b838ce03-c2f6-8a44-bdf5-c6b2ee73d50c",
								true,
							},
							
							{
								"3ada3e38-a619-d245-a64e-e8bc3fc74cae",
								true,
							},
						},
						uuid = "fe92bb57-3f33-0c7d-9339-afdc6ca364cf",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "maps",
						uuid = "118ac649-8a51-f8ee-add8-7782806f1cd4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "raidwides",
						spellIDList = 
						{
							31081,
							31083,
							31105,
							31107,
						},
						uuid = "7b413ea1-639c-552d-aabc-6ecc80ea891b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						name = "combat",
						uuid = "c85a757a-3279-3ba8-8dc4-cb6aa2933bb8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or e.castinginfo.channelingid~=eventArgs.spellID then return false end\nlocal remain=e.castinginfo.casttime-e.castinginfo.channeltime\nreturn remain>0 and remain<=1.75",
						name = "window",
						uuid = "62eceb50-d40a-dca6-acde-dc620dee8335",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						jobIDList = 
						{
							38,
						},
						name = "jobs",
						uuid = "e6d367d2-d8ad-428a-919b-26db1f9c12b9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionID = 16012,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "ready",
						uuid = "b838ce03-c2f6-8a44-bdf5-c6b2ee73d50c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not p or not e or TensorCore.getDistance2d(p.pos,e.pos)>30+e.hitradius then return false end\nlocal remain=e.castinginfo.casttime-e.castinginfo.channeltime+.3\nfor _,id in ipairs({1826,1934,1951}) do\n local b=TensorCore.getBuff(p,id)\n if b and b.duration>=remain then return false end\nend\nreturn true",
						name = "needed",
						uuid = "3ada3e38-a619-d245-a64e-e8bc3fc74cae",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Trash",
			eventType = 3,
			name = "[Mit] Trash raidwides - DNC Shield Samba",
			uuid = "243733c3-568f-a8e6-8218-73faecb552bc",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Sildihn criterion/Mitigations",
			name = "Silkie",
			uuid = "d2030b4d-8727-3d4f-8a83-4dc268192baa",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "ecbf4d35-370a-598c-b7a4-7b8e285c31b3",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Silkie",
						uuid = "20e5eb3d-2101-66aa-9daa-85cfb0c3e951",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "ac4d64f0-61f4-7d09-b17b-f3dc918a7f84",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "79990097-0fa6-3cca-b05c-b2b45fc0ecab",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7549,
						conditions = 
						{
							
							{
								"01fdc376-0d47-4ea6-b080-2dce7dd2f832",
								true,
							},
							
							{
								"00a2c59e-d02a-0e30-81e9-ac58e4422d6a",
								true,
							},
							
							{
								"0f28bc8d-327f-c821-a36d-98f891c20a7e",
								true,
							},
							
							{
								"adca4c80-2ca1-740a-921d-c97cfde16dbd",
								true,
							},
							
							{
								"bd89c91b-8153-d665-99b9-ac7e9a0369f8",
								true,
							},
							
							{
								"2de14d58-d694-f051-90e5-92aea9323c73",
								true,
							},
							
							{
								"c4d40983-0b87-ef4c-b68f-07c7ee4fe956",
								true,
							},
							
							{
								"2e05a79c-9f30-ff25-8868-31b0a704fbac",
								true,
							},
							
							{
								"41e0be91-818e-a280-93ec-c0a1752e4e1a",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Feint - Total Wash",
						targetType = "Event Entity",
						uuid = "77509856-52e3-3c85-a0ef-ee3f487ca642",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "19b6f35d-4e5f-9af8-b495-a96701f73858",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Silkie",
						uuid = "4db67568-9b93-2596-90b9-367c09f0a553",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "752b1b2f-d37e-4e3c-a6fc-f3ed86c67579",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "28f20f0c-7f4a-f04b-820f-bae131d183fc",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						name = "Silkie",
						uuid = "00a2c59e-d02a-0e30-81e9-ac58e4422d6a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30544,
						name = "Total Wash",
						spellIDList = 
						{
							30544,
							30579,
						},
						uuid = "adca4c80-2ca1-740a-921d-c97cfde16dbd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7549,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Feint ready",
						uuid = "c4d40983-0b87-ef4c-b68f-07c7ee4fe956",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 20 or job == 22 or job == 30 or job == 34 or job == 39 or job == 41",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						jobIDList = 
						{
							2,
							4,
							29,
							34,
							39,
							41,
						},
						jobValue = "VIPER",
						name = "Melee jobs",
						uuid = "bd89c91b-8153-d665-99b9-ac7e9a0369f8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if eventArgs.spellID==30579 then return true end\nreturn TensorReactions_CurrentCombatTimer < 300",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Before enrage",
						uuid = "2e05a79c-9f30-ff25-8868-31b0a704fbac",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if eventArgs.spellID==30579 then return true end\nreturn TensorReactions_CurrentCombatTimer < 120 or (TensorReactions_CurrentCombatTimer >= 240 and TensorReactions_CurrentCombatTimer < 300)",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Normal-wash window",
						uuid = "41e0be91-818e-a280-93ec-c0a1752e4e1a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local duration = tonumber(eventArgs.channelTimeMax)\nif duration == nil or duration <= 0 then\n    return true\nend\n-- Time left comes from the caster's own cast bar.\nlocal caster = TensorCore.mGetEntity(eventArgs.entityID)\nlocal cast = caster and caster.castinginfo\nif not cast or cast.channelingid ~= eventArgs.spellID then return false end\nreturn duration - cast.channeltime <= 1.25",
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Near cast end",
						uuid = "2de14d58-d694-f051-90e5-92aea9323c73",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if eventArgs.spellID==30544 then return true end\nlocal e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or e.castinginfo.channelingid~=30579 then return false end\nlocal start=GUI:GetTime()-e.castinginfo.channeltime\nlocal s=_G.JacobSilkieWashMit\nif not s or s.boss~=e.id or start<s.start-1 then s={boss=e.id,start=start,count=0};_G.JacobSilkieWashMit=s end\nif s.count==0 or math.abs(start-s.start)>1 then s.start=start;s.count=s.count+1 end\nreturn s.count%2==0",
						name = "Savage wash rotation",
						uuid = "0f28bc8d-327f-c821-a36d-98f891c20a7e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "01fdc376-0d47-4ea6-b080-2dce7dd2f832",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Silkie",
			eventType = 3,
			name = "[Mit] Silkie Total Wash - Melee Feint",
			uuid = "f9842a2c-d504-bccb-a2f6-b2464bf877a9",
			version = 2,
		},
		inheritedIndex = 93,
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "a49b1712-8e01-e485-baad-9d454937778f",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Silkie",
						uuid = "59b249b1-0964-67e6-981b-ae71c6857d96",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "2f8b2cbb-08ac-b215-be33-14853b6bca2d",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "b3bcac4d-be5a-fcb5-aa61-6f841ee1c90e",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7548,
						conditions = 
						{
							
							{
								"dc319243-58bb-8b3d-ab96-c63a37d1503e",
								true,
							},
							
							{
								"7445ce75-8036-b668-ada7-e15c284c657f",
								true,
							},
							
							{
								"42cdb118-dea1-97f3-8d94-5e9791eeed8f",
								true,
							},
							
							{
								"23727dd1-f7cd-e4ca-9a9d-57439a366205",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Arm's Length - Dust Bluster",
						uuid = "a3b6e5b6-b1bb-ac2f-af4a-58f406f31ceb",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "63f5b900-25d9-58f9-8893-d0449677ec69",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Silkie",
						uuid = "b083c4cb-357a-25b0-9d5c-554a546ed979",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "1aab60f9-6ab1-9853-841b-c6b5efea9bc8",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "a55403a2-dcad-4f6c-b86d-830da38238d2",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						name = "Silkie",
						uuid = "dc319243-58bb-8b3d-ab96-c63a37d1503e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30572,
						name = "Dust Bluster",
						spellIDList = 
						{
							30572,
							30607,
						},
						uuid = "7445ce75-8036-b668-ada7-e15c284c657f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						jobIDList = 
						{
							19,
							21,
							32,
							37,
							20,
							22,
							30,
							34,
							39,
							41,
							23,
							31,
							38,
						},
						jobValue = "WARRIOR",
						name = "Tanks and physical DPS",
						uuid = "42cdb118-dea1-97f3-8d94-5e9791eeed8f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7548,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Arm's Length ready",
						uuid = "23727dd1-f7cd-e4ca-9a9d-57439a366205",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Silkie",
			eventType = 3,
			name = "[Mit/Utility] Silkie Dust Bluster - Physical Arm's Length",
			uuid = "69d318d6-db60-59a5-aa03-fb44f00a5f47",
			version = 2,
		},
		inheritedIndex = 94,
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "34083583-61a2-1951-b3f2-76f3b95c2af6",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "6e3a0b9f-e901-4ca9-af21-7aabd7c1b8bf",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "3bf0d744-d95f-e876-99bf-e2b49a56798f",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7388,
						conditions = 
						{
							
							{
								"eba30ecb-4507-4cfe-96a1-534b31346020",
								true,
							},
							
							{
								"6bb0467a-24a0-6da7-87e8-adcdb731abb4",
								true,
							},
							
							{
								"8e4a0059-b6ca-9d5f-8b8a-18a991536eff",
								true,
							},
							
							{
								"b8b32624-a125-c0bd-a67c-f507a8a96719",
								true,
							},
							
							{
								"130eaa0d-95ba-363d-88e2-1e056ba6c761",
								true,
							},
							
							{
								"f6cad215-db62-a40a-a867-888cf8b118a7",
								true,
							},
							
							{
								"3ac8dbc8-affb-ecaf-a9c5-7c74a4934383",
								true,
							},
							
							{
								"6d586bbb-ca96-7c26-827b-f0e1fb833a17",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Shake It Off",
						uuid = "1a1482d4-4ecf-a965-8425-025bdc00d562",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "5482a5fc-f199-0126-9db4-5c1a35900fb2",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "37a441d5-1306-0b21-ac2e-c0e2c3142fe6",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "02f86108-c594-91a8-9bdf-b60933120624",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						name = "Silkie",
						uuid = "6bb0467a-24a0-6da7-87e8-adcdb731abb4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30544,
						name = "Total Wash",
						spellIDList = 
						{
							30544,
							30579,
						},
						uuid = "b8b32624-a125-c0bd-a67c-f507a8a96719",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 13,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						jobValue = "WARRIOR",
						name = "WAR",
						uuid = "130eaa0d-95ba-363d-88e2-1e056ba6c761",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7388,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Shake It Off ready",
						uuid = "f6cad215-db62-a40a-a867-888cf8b118a7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 300",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Before enrage",
						uuid = "3ac8dbc8-affb-ecaf-a9c5-7c74a4934383",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer >= 120 and TensorReactions_CurrentCombatTimer < 220",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Normal-wash window",
						uuid = "6d586bbb-ca96-7c26-827b-f0e1fb833a17",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.spellID==30544",
						name = "Savage wash rotation",
						uuid = "8e4a0059-b6ca-9d5f-8b8a-18a991536eff",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "eba30ecb-4507-4cfe-96a1-534b31346020",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Silkie",
			eventType = 3,
			name = "[Mit] Silkie Total Wash - WAR Shake It Off",
			uuid = "c3905e39-c9c2-aa44-9f9d-dd934be00274",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "23551854-9f2f-f8fb-a155-127c03437d60",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "cc959b0e-a7c4-eaf9-81c6-8b6bd38daa25",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "007b2324-492e-1534-aeb2-3c6269798bdd",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7535,
						conditions = 
						{
							
							{
								"9f3ae53e-294d-406b-92b2-58c380933ca5",
								true,
							},
							
							{
								"586d395d-f7af-e1d8-b683-150810bb4b3a",
								true,
							},
							
							{
								"ee6e9dbb-92bc-b4fa-a866-9e5698a387b3",
								true,
							},
							
							{
								"d333deeb-9384-3bc6-8610-494a38c85985",
								true,
							},
							
							{
								"7e9ed185-05a4-7bc1-920b-373c0ecca2db",
								true,
							},
							
							{
								"530d9903-fd02-ddab-9c62-e564eec65530",
								true,
							},
							
							{
								"9eba5472-9767-c520-a32f-8c507c4739d0",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Reprisal",
						targetType = "Event Entity",
						uuid = "36afabb0-a7ac-69c2-b9f4-772e8c90ab51",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "7946f7ff-e1cc-1fa7-b576-ff6c6703a3da",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "856d2e70-0c9c-47f8-a15f-8f4644b5a859",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "0ba07b47-1d19-ce55-9f83-f2b2a9ad13c0",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						name = "Silkie",
						uuid = "586d395d-f7af-e1d8-b683-150810bb4b3a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30544,
						name = "Total Wash",
						spellIDList = 
						{
							30544,
							30579,
						},
						uuid = "d333deeb-9384-3bc6-8610-494a38c85985",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						jobIDList = 
						{
							1,
							3,
							32,
							37,
						},
						jobValue = "WARRIOR",
						name = "Tanks",
						uuid = "7e9ed185-05a4-7bc1-920b-373c0ecca2db",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7535,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Reprisal ready",
						uuid = "530d9903-fd02-ddab-9c62-e564eec65530",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 300",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Before enrage",
						uuid = "9eba5472-9767-c520-a32f-8c507c4739d0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.spellID==30544",
						name = "Savage wash rotation",
						uuid = "ee6e9dbb-92bc-b4fa-a866-9e5698a387b3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "9f3ae53e-294d-406b-92b2-58c380933ca5",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Silkie",
			eventType = 3,
			name = "[Mit] Silkie Total Wash - Tank Reprisal",
			uuid = "00302044-269f-154b-940d-634f16be635c",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "cdb23b9d-aff8-d83b-8d8c-1ce411afafaa",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "166bb073-5c20-d839-9d14-b88b1a221081",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "e6bd8637-2b0d-ae55-924f-18a4f5fc013a",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "ACR",
						conditions = 
						{
							
							{
								"a54852fb-1d81-46a8-9cb9-1e9519904a10",
								true,
							},
							
							{
								"110ec150-54bc-273e-bc9c-286af454aaff",
								true,
							},
							
							{
								"ceaefc16-f44c-b8b2-b48d-75df59000cf9",
								true,
							},
							
							{
								"9e4291a8-da99-e8bb-8bbf-303bab329ffd",
								true,
							},
							
							{
								"0739cb27-549b-c814-8503-6d40147bfa24",
								true,
							},
							
							{
								"43f7acea-e394-f98c-9644-40d7c091aa26",
								true,
							},
							
							{
								"6fbbe75d-e41d-fb02-836a-65739b9240f9",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						gVar = "ACR_RikuSCH3_Healbar_SacredSoil",
						name = "Sacred Soil - Total Wash",
						uuid = "4637162d-17f3-dfdf-be74-5aff8abbd5c0",
						variableTogglesType = 3,
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "7b457d0e-1df8-b5ad-b604-09d2f29645b7",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "c40b17b8-da4a-f4e2-8b6b-ae7396dd266d",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "fb9a958c-5313-d106-818e-d13584fff893",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						name = "Silkie",
						uuid = "110ec150-54bc-273e-bc9c-286af454aaff",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30544,
						name = "Total Wash",
						spellIDList = 
						{
							30544,
							30579,
						},
						uuid = "9e4291a8-da99-e8bb-8bbf-303bab329ffd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 28",
						conditionType = 13,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						jobValue = "SCHOLAR",
						name = "Scholar job",
						uuid = "0739cb27-549b-c814-8503-6d40147bfa24",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 188,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Sacred Soil ready",
						uuid = "43f7acea-e394-f98c-9644-40d7c091aa26",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 300",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Before enrage",
						uuid = "6fbbe75d-e41d-fb02-836a-65739b9240f9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.spellID==30544",
						name = "Savage wash rotation",
						uuid = "ceaefc16-f44c-b8b2-b48d-75df59000cf9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "a54852fb-1d81-46a8-9cb9-1e9519904a10",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Silkie",
			eventType = 3,
			name = "[Mit] Silkie Total Wash - SCH Sacred Soil",
			uuid = "b2b3e468-e25a-704c-9056-1a84126d0b03",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "5d406d36-df8e-23b0-8caf-e32daff3024c",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "26562e9e-2839-a9a5-a34b-a5ddff19ebe1",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "07911a7a-f208-6bc7-b86f-dc9ab0987641",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "ACR",
						actionID = 7560,
						conditions = 
						{
							
							{
								"6585ac92-066c-5de1-97af-86a22246c95e",
								true,
							},
							
							{
								"e22e5542-200c-e8a1-8a25-27ac3d80c5f8",
								true,
							},
							
							{
								"34408cc5-fac4-3daa-b332-efcc582d2368",
								true,
							},
							
							{
								"2aeb9e8d-900b-f404-a15a-88ae5de61dbe",
								true,
							},
							
							{
								"65f16bee-3621-9b56-9c67-18cf58d41683",
								true,
							},
							
							{
								"9743ff8d-e512-ff55-a586-7f2e614a9a93",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						gVar = "ACR_TensorNuke4_Hotbar_Addle",
						name = "Request Addle",
						targetType = "Event Entity",
						uuid = "3a7ae2b4-d345-a2a2-ab75-0b2c857dba0f",
						variableTogglesType = 2,
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "d129cbf8-adba-e611-949d-c322be8680ad",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "cb66e8a0-ac4e-e4d0-a2bf-8ebec86b7079",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "ce1b2bc4-4610-5ce6-9894-b11f047060b7",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						name = "Silkie",
						uuid = "34408cc5-fac4-3daa-b332-efcc582d2368",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30544,
						name = "Assigned Silkie damage",
						spellIDList = 
						{
							30544,
							30579,
						},
						uuid = "2aeb9e8d-900b-f404-a15a-88ae5de61dbe",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 25 or job == 27 or job == 35 or job == 42",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						jobIDList = 
						{
							25,
							27,
							35,
							42,
						},
						jobValue = "BLACKMAGE",
						name = "Caster jobs",
						uuid = "65f16bee-3621-9b56-9c67-18cf58d41683",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7560,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Addle ready",
						uuid = "7952f89a-14d6-a5a8-b729-335ceb72448b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 300",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Before enrage",
						uuid = "e15277a0-45fc-9db4-8133-57d7f93785de",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return (TensorReactions_CurrentCombatTimer >= 120 and TensorReactions_CurrentCombatTimer < 220) or (TensorReactions_CurrentCombatTimer >= 240 and TensorReactions_CurrentCombatTimer < 300)",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Normal-wash window",
						uuid = "0904f886-2cda-fed8-a424-7a1a482b668f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.sildihnControl\nif not s then return false end\nlocal n=s.wash(eventArgs)\nreturn n == 2 or n == 4",
						name = "Caster: washes 2 and 4",
						uuid = "e22e5542-200c-e8a1-8a25-27ac3d80c5f8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Criterion/Savage",
						uuid = "6585ac92-066c-5de1-97af-86a22246c95e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nlocal t=TensorCore.mGetTarget()\nif not e or not t or t.id~=e.id or e.castinginfo.channelingid~=eventArgs.spellID then return false end\nlocal remaining=e.castinginfo.casttime-e.castinginfo.channeltime\nreturn remaining>.3 and remaining<=5",
						name = "Live cast and selected source",
						uuid = "9743ff8d-e512-ff55-a586-7f2e614a9a93",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Silkie",
			eventType = 3,
			name = "[Mit] Silkie Total Wash - Caster Addle",
			timeout = 6,
			uuid = "68989991-6ae5-68eb-883e-288c55f75cd3",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "68276c4d-b821-b6c1-aa4c-33c5281e27e6",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "d97fd2f4-4ef2-a847-8152-72237f92f951",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "01a34db0-b2b2-1997-bfa5-69c85231dc4f",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 16538,
						conditions = 
						{
							
							{
								"93ee510c-4229-44dd-9b70-859edb2bc7d5",
								true,
							},
							
							{
								"23d45d22-e397-6abc-8019-e8bf3d980a07",
								true,
							},
							
							{
								"fe62372e-b027-073b-9010-ebf50704754e",
								true,
							},
							
							{
								"946015c5-a179-fc93-bdbc-5544fc08829a",
								true,
							},
							
							{
								"5eb58162-0676-d5bd-9508-b397e05503be",
								true,
							},
							
							{
								"b1a3295c-13a3-6f8f-8330-dc8a2392a4e8",
								true,
							},
							
							{
								"711a1b22-1adb-1f0b-8ce8-d383dda4acbf",
								true,
							},
							
							{
								"78abfe8d-1f3a-0f6f-a295-76a8079b6382",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Fey Illumination",
						uuid = "2250a7b9-af23-c857-a7c7-ea6b7398b67f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "5f8297ee-7899-87d3-a96b-d30336c3e357",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "7a0242a4-e259-aa85-b98c-219d8bd59957",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "03376c2b-6f61-31d5-8832-eb5d62a44f26",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						name = "Silkie",
						uuid = "23d45d22-e397-6abc-8019-e8bf3d980a07",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30544,
						name = "Total Wash",
						spellIDList = 
						{
							30544,
							30579,
						},
						uuid = "946015c5-a179-fc93-bdbc-5544fc08829a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 28",
						conditionType = 13,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						jobValue = "SCHOLAR",
						name = "Scholar job",
						uuid = "5eb58162-0676-d5bd-9508-b397e05503be",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16538,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Fey Illumination ready",
						uuid = "b1a3295c-13a3-6f8f-8330-dc8a2392a4e8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 300",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Before enrage",
						uuid = "711a1b22-1adb-1f0b-8ce8-d383dda4acbf",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 120 or (TensorReactions_CurrentCombatTimer >= 240 and TensorReactions_CurrentCombatTimer < 300)",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Normal-wash window",
						uuid = "78abfe8d-1f3a-0f6f-a295-76a8079b6382",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.spellID==30544",
						name = "Savage wash rotation",
						uuid = "fe62372e-b027-073b-9010-ebf50704754e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "93ee510c-4229-44dd-9b70-859edb2bc7d5",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Silkie",
			eventType = 3,
			name = "[Mit] Silkie Total Wash - SCH Fey Illumination",
			uuid = "f0d0eff3-0b17-19d6-9363-239c45297070",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "ecea4346-2e9e-7eb6-b70c-86a9a744213d",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "972fc62c-8523-635b-bf69-928b9209bd7a",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "dc5f6b75-5158-0d01-81b0-51a7bb2ba7ca",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 25868,
						conditions = 
						{
							
							{
								"a63972a3-8fd3-4f91-b2a4-831545460a5a",
								true,
							},
							
							{
								"f350cc5e-6c80-4cfe-9b1e-29f704d66afe",
								true,
							},
							
							{
								"3d214d98-44d6-7680-9dc7-318bf819e7fe",
								true,
							},
							
							{
								"6b9d0b79-510e-21c5-9b8b-111a0219fc12",
								true,
							},
							
							{
								"53907c0a-5d9d-5aac-8343-46486f14cf08",
								true,
							},
							
							{
								"31f28c1c-44f5-2713-b147-c58c776c543a",
								true,
							},
							
							{
								"eecead5f-b851-6d61-a257-86cb5474fcc2",
								true,
							},
							
							{
								"1c26feb6-3294-a071-9555-122222cbf822",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Expedient",
						uuid = "ddf7521f-509f-ff62-9846-64886012600b",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "b98933f3-b3ae-ff50-ab8f-1c30636604f5",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "91585f85-b63d-ec7b-9a30-305727a6c9b5",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "12527fcf-1103-9046-b83e-65f7968583a8",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						name = "Silkie",
						uuid = "f350cc5e-6c80-4cfe-9b1e-29f704d66afe",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30544,
						name = "Total Wash",
						spellIDList = 
						{
							30544,
							30579,
						},
						uuid = "6b9d0b79-510e-21c5-9b8b-111a0219fc12",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 28",
						conditionType = 13,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						jobValue = "SCHOLAR",
						name = "Scholar job",
						uuid = "53907c0a-5d9d-5aac-8343-46486f14cf08",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 25868,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Expedient ready",
						uuid = "31f28c1c-44f5-2713-b147-c58c776c543a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 300",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Before enrage",
						uuid = "eecead5f-b851-6d61-a257-86cb5474fcc2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer >= 120 and TensorReactions_CurrentCombatTimer < 220",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Normal-wash window",
						uuid = "1c26feb6-3294-a071-9555-122222cbf822",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.spellID==30544",
						name = "Savage wash rotation",
						uuid = "3d214d98-44d6-7680-9dc7-318bf819e7fe",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "a63972a3-8fd3-4f91-b2a4-831545460a5a",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Silkie",
			eventType = 3,
			name = "[Mit] Silkie Total Wash - SCH Expedient",
			uuid = "896fd5a8-ed58-2b78-8e72-d9ae3222d687",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "2b431849-af92-daf3-a1e5-70dfcff59726",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "5297b1ce-c7d6-b66a-a6a2-6b31c1d94fc9",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "70c0e1c0-8ec3-d6ca-a642-ce1bb6b6c670",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 16012,
						conditions = 
						{
							
							{
								"397ae6c9-c262-2b2c-b29d-91e0952f1b14",
								true,
							},
							
							{
								"eb4e8f98-bd23-6d2f-b67b-3044ebe5d78b",
								true,
							},
							
							{
								"1096d741-7209-5859-b0b6-84a0c1764e9b",
								true,
							},
							
							{
								"d56161f6-8749-c35c-8453-c360034f81d8",
								true,
							},
							
							{
								"b212e664-5aeb-3521-aa29-3feb1590edc3",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Shield Samba",
						uuid = "f98822b5-12ad-2396-9aa8-df04e5901cbf",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "2020c4f6-44c9-ad03-9108-24df2a7ae3be",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "5f134e0e-25f4-5950-aabd-3f4e5b9a64b6",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "9414bccf-dfb2-6a8c-b6e5-0f6a539edccc",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						name = "Silkie",
						uuid = "6ac94545-725b-05c2-a097-a9dc30ecbda0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30544,
						name = "Assigned Silkie damage",
						spellIDList = 
						{
							30544,
							30579,
							30557,
							30592,
						},
						uuid = "1096d741-7209-5859-b0b6-84a0c1764e9b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 38",
						conditionType = 13,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						jobValue = "DANCER",
						name = "Dancer job",
						uuid = "d56161f6-8749-c35c-8453-c360034f81d8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16012,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Shield Samba ready",
						uuid = "b212e664-5aeb-3521-aa29-3feb1590edc3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if eventArgs.spellID==30579 then return true end\nreturn TensorReactions_CurrentCombatTimer < 300",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Before enrage",
						uuid = "4539cfce-e8d3-5452-a1b6-74fea98a29de",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if eventArgs.spellID==30579 then return true end\nreturn (TensorReactions_CurrentCombatTimer >= 120 and TensorReactions_CurrentCombatTimer < 220) or (TensorReactions_CurrentCombatTimer >= 240 and TensorReactions_CurrentCombatTimer < 300)",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Normal-wash window",
						uuid = "f1f89e79-ccfc-bc5b-a126-a2516b2760e5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.sildihnControl\nif not s then return false end\nlocal n=s.wash(eventArgs)\nreturn n~=nil and (n==0 or n%2==0)",
						name = "Physical ranged: opener and wash 2",
						uuid = "eb4e8f98-bd23-6d2f-b67b-3044ebe5d78b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Criterion/Savage",
						uuid = "397ae6c9-c262-2b2c-b29d-91e0952f1b14",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Silkie",
			eventType = 3,
			name = "[Mit] Silkie Total Wash - DNC Shield Samba",
			timeout = 6,
			uuid = "63e2cd90-8707-7d0f-899e-6bdd60cd9eed",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "88c8b361-7b8a-5cb7-9723-f479b07a5c65",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "658bae69-5f46-9b10-84f5-3d8c6dd119a9",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "f28ac2ac-20d5-f2e1-8e3c-a0273fa7dc0a",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 44,
						conditions = 
						{
							
							{
								"d23f482e-77b0-3d30-be48-98f13ee5879a",
								true,
							},
							
							{
								"6b36a30d-302c-b624-8e89-1b15b7d11592",
								true,
							},
							
							{
								"b26e234e-de69-9cf7-90da-6eb44988958f",
								true,
							},
							
							{
								"80178a1c-da11-2b96-bdca-3434561fd878",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Vengeance",
						uuid = "c5c81428-598f-6544-8bd2-dcf24339d440",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "52059bbf-4a8e-ae07-b67b-b34d4d3ccd51",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "d0527a52-9c5c-f1db-9e8d-f0f7396aa182",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "26088bfd-feb8-ddc2-8d72-4edad1594dd4",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						name = "Silkie",
						uuid = "d23f482e-77b0-3d30-be48-98f13ee5879a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30543,
						name = "Carpet Beater",
						spellIDList = 
						{
							30543,
							30578,
						},
						uuid = "6b36a30d-302c-b624-8e89-1b15b7d11592",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 13,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						jobValue = "WARRIOR",
						name = "WAR",
						uuid = "b26e234e-de69-9cf7-90da-6eb44988958f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 44,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Vengeance ready",
						uuid = "80178a1c-da11-2b96-bdca-3434561fd878",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Silkie",
			eventType = 3,
			name = "[Mit] Silkie Carpet Beater - WAR Vengeance",
			uuid = "62dd0d3a-68ae-8fde-883b-56fcaf01f1ad",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "2c51542a-21d0-e85d-8e4e-851b82637d65",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "9f9b57cb-2857-7e29-b3d5-00bd6e9fc799",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "ff5a4547-16a7-0332-81d2-60bfd373908c",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 25751,
						conditions = 
						{
							
							{
								"ec4cd126-4cf9-0c6f-8aa7-686bc16f9919",
								true,
							},
							
							{
								"c9fdbf44-f37b-65b8-9404-6c7ea7824368",
								true,
							},
							
							{
								"1e68244f-58ca-c28b-81ea-a32df2fc3d1f",
								true,
							},
							
							{
								"fceb8459-bcd0-543c-8d00-061cc08faf6d",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Bloodwhetting",
						uuid = "f8410449-d371-e772-8e0d-d5e461ef0538",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "f986ddd5-e358-d53f-9310-3ff5bbfdcf7b",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "d9c01e64-ff40-1c1e-b15b-c691c842d44f",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "23b3cf1c-dc6d-4fdc-ad6e-404f4a261899",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						name = "Silkie",
						uuid = "ec4cd126-4cf9-0c6f-8aa7-686bc16f9919",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30543,
						name = "Carpet Beater",
						spellIDList = 
						{
							30543,
							30578,
						},
						uuid = "c9fdbf44-f37b-65b8-9404-6c7ea7824368",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 13,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						jobValue = "WARRIOR",
						name = "WAR",
						uuid = "1e68244f-58ca-c28b-81ea-a32df2fc3d1f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 25751,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Bloodwhetting ready",
						uuid = "fceb8459-bcd0-543c-8d00-061cc08faf6d",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Silkie",
			eventType = 3,
			name = "[Mit] Silkie Carpet Beater - WAR Bloodwhetting",
			uuid = "5ec53f12-7c48-28cf-ab39-0a7526df721e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "0c94ad46-8ffa-c589-b60b-a944245a08fb",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "ddfca805-49cd-5ff9-a3db-8b354479d424",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "f9b26fb5-7670-ce6a-8594-302d01e01917",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7531,
						conditions = 
						{
							
							{
								"501fe0fe-7a81-4729-aa38-5b6e7bccbed8",
								true,
							},
							
							{
								"20fb0895-01d9-8ec7-a099-88df8f26615c",
								true,
							},
							
							{
								"f45f15d1-bfc2-5607-bd91-9cbc00fb2c56",
								true,
							},
							
							{
								"111b60b9-b0aa-3e84-8dcd-f05bb6bd8b21",
								true,
							},
							
							{
								"91d857ad-0b6c-fc90-ac8a-e8f820fec194",
								true,
							},
							
							{
								"3e2457f0-4cbc-5603-9fd7-79a0d9a75de4",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Rampart - Carpet Beater",
						uuid = "70986e95-2ee2-e937-81cf-642b9ed0a57d",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "447f550a-346a-0a10-a6ad-6aa0d5a18df8",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "a7a2e3c7-e746-3db2-bc34-531e0ee9d38b",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "695e2ab0-c78f-2161-b93a-cff7a8767b07",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						name = "Silkie",
						uuid = "20fb0895-01d9-8ec7-a099-88df8f26615c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30543,
						name = "Carpet Beater",
						spellIDList = 
						{
							30543,
							30578,
						},
						uuid = "f45f15d1-bfc2-5607-bd91-9cbc00fb2c56",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 13,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						jobValue = "WARRIOR",
						name = "WAR",
						uuid = "111b60b9-b0aa-3e84-8dcd-f05bb6bd8b21",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7531,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Rampart ready",
						uuid = "91d857ad-0b6c-fc90-ac8a-e8f820fec194",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 120",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "First Carpet Beater",
						uuid = "3e2457f0-4cbc-5603-9fd7-79a0d9a75de4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "501fe0fe-7a81-4729-aa38-5b6e7bccbed8",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Silkie",
			enabled = false,
			eventType = 3,
			name = "[Mit] Silkie Carpet Beater - WAR Rampart (disabled)",
			uuid = "dec222ab-df33-42a7-9300-ac30ada9d959",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "ef2daa60-09d1-28bc-a9df-caad1d0442a5",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "29d1f21c-e63c-e07c-8f92-12df000416be",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "1994b9f9-0a0e-ded0-8f78-88669d35fd7a",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 3540,
						conditions = 
						{
							
							{
								"843ee456-aa74-47ba-bf9b-e5f2f385a571",
								true,
							},
							
							{
								"f1ebec50-a6ec-4b57-bc7f-62a8424b8443",
								true,
							},
							
							{
								"74a451c1-1400-b1c3-9d2e-66c681cc1f16",
								true,
							},
							
							{
								"4e33f4ae-d3cf-5736-a044-5f0f74e68e72",
								true,
							},
							
							{
								"96275419-df94-6a25-b505-ace84bbbf23b",
								true,
							},
							
							{
								"28455f91-73b6-946a-8205-16d47ffd79ba",
								true,
							},
							
							{
								"3dac32b5-bb10-cbaf-ad4b-798979b9b8e9",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Divine Veil",
						uuid = "714860a5-1f64-f21c-933e-7de0ace645b7",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "aeee13fb-5d82-ce03-82ce-579588276c5c",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "ab385118-2762-463f-ada1-0375701e9bd7",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "0441c729-4a0c-94aa-b59e-647f85ed8d3a",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						name = "Silkie",
						uuid = "f1ebec50-a6ec-4b57-bc7f-62a8424b8443",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30544,
						name = "Total Wash",
						spellIDList = 
						{
							30544,
							30579,
						},
						uuid = "4e33f4ae-d3cf-5736-a044-5f0f74e68e72",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						jobIDList = 
						{
							19,
						},
						name = "Paladin",
						uuid = "96275419-df94-6a25-b505-ace84bbbf23b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 3540,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Divine Veil ready",
						uuid = "28455f91-73b6-946a-8205-16d47ffd79ba",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer >= 120 and TensorReactions_CurrentCombatTimer < 220",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Normal-wash window",
						uuid = "3dac32b5-bb10-cbaf-ad4b-798979b9b8e9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.spellID==30544",
						name = "Savage wash rotation",
						uuid = "74a451c1-1400-b1c3-9d2e-66c681cc1f16",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "843ee456-aa74-47ba-bf9b-e5f2f385a571",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Silkie",
			eventType = 3,
			name = "[Mit] Silkie Total Wash - Divine Veil",
			uuid = "d25e3aff-f11e-e455-b9c7-5e2d83cab31f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "43c3cc36-3d08-ce4a-9d7a-1c4acd15f07a",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "421a61dc-ed75-b7d9-adee-675590c52429",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "95fcb76d-a989-ce47-a4f8-2d2717cb74f5",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 16160,
						conditions = 
						{
							
							{
								"90642cc7-c9af-4c83-842e-4b170e784380",
								true,
							},
							
							{
								"7ed0152c-9a0d-d7c8-a9b7-5b880c40b530",
								true,
							},
							
							{
								"c956a019-2caf-9185-8954-9008352e87ee",
								true,
							},
							
							{
								"50708d5d-ec8e-dc75-a787-f883b8ed304c",
								true,
							},
							
							{
								"1f03106a-1334-0c7e-886f-b506c2c4fb04",
								true,
							},
							
							{
								"8cfd6c78-754e-34e5-a44a-a90f2a61fcf4",
								true,
							},
							
							{
								"126511ba-352c-4c89-b22f-611ffce75d14",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Heart of Light",
						uuid = "2c362eae-9b02-ed0a-ae0d-224fb7329eae",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "21189d76-1863-b8d3-9644-2156ca086ff8",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "e7cba0e7-6b06-f224-a7e8-9273e4268a84",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "a50884dd-c75f-f284-824d-42c2af7f52af",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						name = "Silkie",
						uuid = "7ed0152c-9a0d-d7c8-a9b7-5b880c40b530",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30544,
						name = "Total Wash",
						spellIDList = 
						{
							30544,
							30579,
						},
						uuid = "50708d5d-ec8e-dc75-a787-f883b8ed304c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						jobIDList = 
						{
							37,
						},
						name = "Gunbreaker",
						uuid = "1f03106a-1334-0c7e-886f-b506c2c4fb04",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16160,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Heart of Light ready",
						uuid = "8cfd6c78-754e-34e5-a44a-a90f2a61fcf4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer >= 120 and TensorReactions_CurrentCombatTimer < 220",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Normal-wash window",
						uuid = "126511ba-352c-4c89-b22f-611ffce75d14",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.spellID==30544",
						name = "Savage wash rotation",
						uuid = "c956a019-2caf-9185-8954-9008352e87ee",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "90642cc7-c9af-4c83-842e-4b170e784380",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Silkie",
			eventType = 3,
			name = "[Mit] Silkie Total Wash - Heart of Light",
			uuid = "35bb6cfb-ade8-1368-b4db-f91fb20f30ac",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "48bd75ef-7670-77d2-9fcf-bb158679d37a",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "838a9796-bd73-619a-ba22-4a943a688cd1",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "4080032e-1747-9fe5-a025-d197afb2489b",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 16471,
						conditions = 
						{
							
							{
								"dc2c831c-5133-4b5f-ab9b-5e3c13a4c6ea",
								true,
							},
							
							{
								"92e8d5f5-72b2-2d31-8f4c-456f947e5df6",
								true,
							},
							
							{
								"ea0e4d0f-916f-3893-a049-a1f612e4e0dd",
								true,
							},
							
							{
								"6c31f00e-be2b-eb90-be3b-ca0caf282a71",
								true,
							},
							
							{
								"0591cd09-8f4d-01dd-9d73-d3f17648de49",
								true,
							},
							
							{
								"ff53e6f6-bf9d-71f0-b6e9-8494c026912b",
								true,
							},
							
							{
								"9b3c7537-c2c2-8752-8d99-e9984b7b5b76",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Dark Missionary",
						uuid = "93f1bb36-ac39-4976-960f-03eeb666ac1f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "2619a413-d2d2-6c0f-866f-7c5b81e56342",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "f419f525-b306-72bf-b3c3-9b2a6660a3de",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Silkie",
						uuid = "b5a291d9-87fd-0fb1-bcda-19b3520d0cfa",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						name = "Silkie",
						uuid = "92e8d5f5-72b2-2d31-8f4c-456f947e5df6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30544,
						name = "Total Wash",
						spellIDList = 
						{
							30544,
							30579,
						},
						uuid = "6c31f00e-be2b-eb90-be3b-ca0caf282a71",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						jobIDList = 
						{
							32,
						},
						name = "Dark Knight",
						uuid = "0591cd09-8f4d-01dd-9d73-d3f17648de49",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16471,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Dark Missionary ready",
						uuid = "ff53e6f6-bf9d-71f0-b6e9-8494c026912b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer >= 120 and TensorReactions_CurrentCombatTimer < 220",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Silkie",
						name = "Normal-wash window",
						uuid = "9b3c7537-c2c2-8752-8d99-e9984b7b5b76",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return eventArgs.spellID==30544",
						name = "Savage wash rotation",
						uuid = "ea0e4d0f-916f-3893-a049-a1f612e4e0dd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "dc2c831c-5133-4b5f-ab9b-5e3c13a4c6ea",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Silkie",
			eventType = 3,
			name = "[Mit] Silkie Total Wash - Dark Missionary",
			uuid = "fbb55dd5-6b53-facf-8eba-91b3dcab9e76",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						actionID = 7405,
						conditions = 
						{
							
							{
								"dff05167-b710-23f7-941e-91ba324b3234",
								true,
							},
							
							{
								"afcc2535-a63b-93fd-b37c-8c906376058a",
								true,
							},
							
							{
								"208ff622-eef7-1587-8228-77eef1876b53",
								true,
							},
							
							{
								"d9ca4037-6f5a-6d18-add3-28b57f9f4aaa",
								true,
							},
							
							{
								"6757232f-88d3-a215-8471-58acda9be291",
								true,
							},
						},
						name = "BRD Troubadour",
						uuid = "dcd1a7c9-50eb-f173-8a91-26b70e009865",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						name = "Silkie",
						uuid = "16eb8c71-c2c2-caa4-bcf0-d5643398bbb0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Assigned Silkie damage",
						spellIDList = 
						{
							30544,
							30579,
							30557,
							30592,
						},
						uuid = "208ff622-eef7-1587-8228-77eef1876b53",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 23",
						dequeueIfLuaFalse = true,
						name = "BRD Troubadour job",
						uuid = "d9ca4037-6f5a-6d18-add3-28b57f9f4aaa",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7405,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "BRD Troubadour ready",
						uuid = "6757232f-88d3-a215-8471-58acda9be291",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return true",
						dequeueIfLuaFalse = true,
						name = "Before enrage",
						uuid = "b1dc421d-da1a-383d-ace3-d002f0ea84e5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return true",
						dequeueIfLuaFalse = true,
						name = "Normal-wash window",
						uuid = "b0a1a1d2-023b-88bb-aa68-088a409685da",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.sildihnControl\nif not s then return false end\nlocal n=s.wash(eventArgs)\nreturn n~=nil and (n==0 or n%2==0)",
						name = "Physical ranged: opener and wash 2",
						uuid = "afcc2535-a63b-93fd-b37c-8c906376058a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Criterion/Savage",
						uuid = "dff05167-b710-23f7-941e-91ba324b3234",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Silkie",
			eventType = 3,
			name = "[Mit] Silkie Savage Total Wash - BRD Troubadour",
			timeout = 6,
			uuid = "51787364-a88c-e886-91c7-dca5de418a92",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						actionID = 16889,
						conditions = 
						{
							
							{
								"5a2a2d31-d97d-cd21-9edf-e27271197330",
								true,
							},
							
							{
								"7161a923-fbf9-6043-9e3a-7f426f82a532",
								true,
							},
							
							{
								"102588cf-2f1f-7e98-8b01-b33ca99b80ef",
								true,
							},
							
							{
								"9813b2d5-b355-492f-906b-d56b9c4b5ccc",
								true,
							},
							
							{
								"462e516d-adb9-fb85-be51-b0e44352e72e",
								true,
							},
						},
						name = "MCH Tactician",
						uuid = "775fbb47-0579-39a9-9623-1e7161c8c917",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						name = "Silkie",
						uuid = "4609b7db-6eab-0dd1-951c-9aeecd76c57a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Assigned Silkie damage",
						spellIDList = 
						{
							30544,
							30579,
							30557,
							30592,
						},
						uuid = "102588cf-2f1f-7e98-8b01-b33ca99b80ef",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 31",
						dequeueIfLuaFalse = true,
						name = "MCH Tactician job",
						uuid = "9813b2d5-b355-492f-906b-d56b9c4b5ccc",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16889,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						name = "MCH Tactician ready",
						uuid = "462e516d-adb9-fb85-be51-b0e44352e72e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return true",
						dequeueIfLuaFalse = true,
						name = "Before enrage",
						uuid = "175ba818-1dc1-1b70-bd9d-9fdd2a62997d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return true",
						dequeueIfLuaFalse = true,
						name = "Normal-wash window",
						uuid = "d98645f7-232b-99e5-94d2-75af6d13ce34",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.sildihnControl\nif not s then return false end\nlocal n=s.wash(eventArgs)\nreturn n~=nil and (n==0 or n%2==0)",
						name = "Physical ranged: opener and wash 2",
						uuid = "7161a923-fbf9-6043-9e3a-7f426f82a532",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Criterion/Savage",
						uuid = "5a2a2d31-d97d-cd21-9edf-e27271197330",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Silkie",
			eventType = 3,
			name = "[Mit] Silkie Savage Total Wash - MCH Tactician",
			timeout = 6,
			uuid = "8acd1540-7d69-47be-9d24-11a422c1fd09",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local function run()\n_G.JacobSilkieWashMit=nil\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"ec9825e0-4fac-4a63-821c-db1c3be08b33",
								true,
							},
						},
						name = "[State] Silkie - Reset wash mitigation OnWipe",
						uuid = "86f12b78-038b-496b-a9bb-259b6b931660",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return _G.JacobSilkieWashMit~=nil",
						dequeueIfLuaFalse = true,
						name = "Wash state exists",
						uuid = "ec9825e0-4fac-4a63-821c-db1c3be08b33",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Silkie",
			eventType = 9,
			execute = "_G.JacobSilkieWashMit=nil",
			name = "[State] Silkie - Reset wash mitigation OnWipe",
			uuid = "d70656e6-5f8b-d7da-8161-a8062c51e986",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local function run()\n_G.JacobSilkieWashMit=nil\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"06c5f792-6a30-429f-bf9c-44b520bb0e24",
								true,
							},
						},
						name = "[State] Silkie - Reset wash mitigation OnMapChange",
						uuid = "259aa1e4-d93b-4e7f-b5f1-589c7b334c10",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return _G.JacobSilkieWashMit~=nil",
						dequeueIfLuaFalse = true,
						name = "Wash state exists",
						uuid = "06c5f792-6a30-429f-bf9c-44b520bb0e24",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Silkie",
			eventType = 11,
			execute = "_G.JacobSilkieWashMit=nil",
			name = "[State] Silkie - Reset wash mitigation OnMapChange",
			uuid = "516e81f5-34f0-76a1-9cfb-ebace3d0b933",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Sildihn criterion/Mitigations",
			name = "Gladiator of Sil'dih",
			uuid = "1d363532-6240-eecf-8d04-428037db6b59",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "37d78b20-8649-4f2d-8e8d-f368801782b3",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "20e93779-c4ec-8415-bf35-659064fa4b25",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "41b77e1e-f9e5-afea-a107-fbb38b5728d4",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7549,
						conditions = 
						{
							
							{
								"16b2df36-09df-462f-aa85-436afdff32e1",
								true,
							},
							
							{
								"d363571b-c084-e255-857b-572bde920e74",
								true,
							},
							
							{
								"02b9893c-5c57-fcb6-a5dd-5857fa8047b0",
								true,
							},
							
							{
								"d82812a7-11e0-19f1-bff0-901a2ca945b0",
								true,
							},
							
							{
								"71869601-5d1b-888e-a9cd-99b7994dea08",
								true,
							},
							
							{
								"b3f77cf3-ccb9-d011-994c-b6e909827d88",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Feint - Rush of Might",
						targetType = "Event Entity",
						uuid = "793f6739-0cba-cd30-b1e4-b7ab88042f4d",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "aea87b39-7c21-f7d6-9cfa-46426af4ac67",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "013618c3-50bf-823e-9ba9-3a0cb198fedf",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "a38fc195-d62c-1274-bc48-8b26469e37b9",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "d363571b-c084-e255-857b-572bde920e74",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Rush of Might",
						spellIDList = 
						{
							30299,
							30300,
						},
						uuid = "02b9893c-5c57-fcb6-a5dd-5857fa8047b0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 20 or job == 22 or job == 30 or job == 34 or job == 39 or job == 41",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							2,
							4,
							29,
							34,
							39,
							41,
						},
						name = "Melee jobs",
						uuid = "d82812a7-11e0-19f1-bff0-901a2ca945b0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7549,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Feint ready",
						uuid = "71869601-5d1b-888e-a9cd-99b7994dea08",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local entity = TensorCore.mGetEntity(eventArgs.entityID)\nreturn entity ~= nil and entity.targetable",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Boss targetable",
						uuid = "b3f77cf3-ccb9-d011-994c-b6e909827d88",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "16b2df36-09df-462f-aa85-436afdff32e1",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			enabled = false,
			eventType = 3,
			name = "[Mit] Gladiator Rush of Might - Melee Feint (disabled: avoidable)",
			uuid = "cdbba4a2-a477-2d35-ac73-35c78fbc2663",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "61004e3a-8557-18d9-8ef5-90a8af34d323",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "ed3b76d5-f575-e971-8db5-3dfe15fa3082",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "70d0fa96-4e6a-5502-8769-3b8dfbe9f0a9",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7549,
						conditions = 
						{
							
							{
								"ac768763-5a70-4c30-958c-42abf7023930",
								true,
							},
							
							{
								"eab126db-b91f-a8ca-a488-6d865eb7ed0f",
								true,
							},
							
							{
								"d0d41ccb-060e-523a-b778-c6d51d130a6b",
								true,
							},
							
							{
								"0bf99972-0e7c-a036-bd08-0d69dd205ecf",
								true,
							},
							
							{
								"0143678b-150d-c15d-a97f-f442432595cf",
								true,
							},
							
							{
								"f9e86eb1-e86e-c7d7-b628-691b7656ebb0",
								true,
							},
							
							{
								"d828b8af-359d-d06e-a3c8-0736f80f3890",
								true,
							},
							
							{
								"ce15bfaa-4170-e5ca-8808-fcd3ed7a5fac",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Feint - Flash of Steel",
						targetType = "Event Entity",
						uuid = "68b7849c-b1d4-3a71-ac36-2b26b5b68c62",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "10d85707-a8c0-e04d-9453-ff2ce9b8b06d",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "2b68d6d6-7b38-1aa9-a4bc-e2d33670b6fe",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "7b98a43f-8e54-1d79-b723-b2dfab3d7b53",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Flash of Steel",
						spellIDList = 
						{
							30284,
							30287,
							30294,
							30321,
							30329,
							30643,
							30651,
							31282,
							31283,
						},
						uuid = "d0d41ccb-060e-523a-b778-c6d51d130a6b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "eab126db-b91f-a8ca-a488-6d865eb7ed0f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 20 or job == 22 or job == 30 or job == 34 or job == 39 or job == 41",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							2,
							4,
							29,
							34,
							39,
							41,
						},
						name = "Melee jobs",
						uuid = "0bf99972-0e7c-a036-bd08-0d69dd205ecf",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7549,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Feint ready",
						uuid = "f9e86eb1-e86e-c7d7-b628-691b7656ebb0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local entity = TensorCore.mGetEntity(eventArgs.entityID)\nreturn entity ~= nil and entity.targetable",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Boss targetable",
						uuid = "d828b8af-359d-d06e-a3c8-0736f80f3890",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer >= 180 and TensorReactions_CurrentCombatTimer < 319",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Post-Mighty Feint window",
						uuid = "ce15bfaa-4170-e5ca-8808-fcd3ed7a5fac",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local duration = tonumber(eventArgs.channelTimeMax)\nif duration == nil or duration <= 0 then\n    return true\nend\n-- Time left comes from the caster's own cast bar.\nlocal caster = TensorCore.mGetEntity(eventArgs.entityID)\nlocal cast = caster and caster.castinginfo\nif not cast or cast.channelingid ~= eventArgs.spellID then return false end\nreturn duration - cast.channeltime <= 1.25",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Near cast end",
						uuid = "0143678b-150d-c15d-a97f-f442432595cf",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "ac768763-5a70-4c30-958c-42abf7023930",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit] Gladiator Flash of Steel - Melee Feint",
			uuid = "eefa4e1e-6606-aa68-ac45-625258d946ce",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "db4e0a5d-0640-6a07-88ce-34ddc1702f52",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "bb674331-6cc1-4215-883b-9540fb5ff2a0",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "87eaa674-b482-9dcd-b13e-95efb65a90d6",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7535,
						conditions = 
						{
							
							{
								"cf3444af-305f-47cb-8df3-a39d9212199a",
								true,
							},
							
							{
								"c1d83262-3ca6-7907-a2cb-0357282b1ae3",
								true,
							},
							
							{
								"647f57b9-f4cf-7828-b7b6-33015551fa76",
								true,
							},
							
							{
								"fcb2cb78-ecd9-08b5-b8fe-0b0858b2536d",
								true,
							},
							
							{
								"71bd3e29-d648-2d0d-bcb6-3f8b4e1d723b",
								true,
							},
							
							{
								"48a5482b-6997-9e7f-becb-31d44cfaae98",
								true,
							},
							
							{
								"b3e4eaae-7fff-9c47-8e68-be6b8f60a75e",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Tank Reprisal",
						targetType = "Event Entity",
						uuid = "cb0991c3-2b40-9078-9da3-06d2405c6b8d",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "79a53341-85cf-80b4-aa00-2d3acd3e6332",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "e5836957-7cf1-f57a-a42a-e7a47565f54c",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "f73c65a4-718d-82a6-a8d6-a79bab1b47cf",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "c1d83262-3ca6-7907-a2cb-0357282b1ae3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Flash of Steel",
						spellIDList = 
						{
							30284,
							30287,
							30294,
							30321,
							30329,
							30643,
							30651,
							31282,
							31283,
						},
						uuid = "647f57b9-f4cf-7828-b7b6-33015551fa76",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							1,
							3,
							32,
							37,
						},
						name = "Tank jobs",
						uuid = "fcb2cb78-ecd9-08b5-b8fe-0b0858b2536d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7535,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Reprisal ready",
						uuid = "71bd3e29-d648-2d0d-bcb6-3f8b4e1d723b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local entity = TensorCore.mGetEntity(eventArgs.entityID)\nreturn entity ~= nil and entity.targetable",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Boss targetable",
						uuid = "48a5482b-6997-9e7f-becb-31d44cfaae98",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 319",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Before enrage",
						uuid = "b3e4eaae-7fff-9c47-8e68-be6b8f60a75e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "cf3444af-305f-47cb-8df3-a39d9212199a",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit] Flash of Steel - Tank Reprisal",
			uuid = "c44714e1-b68f-577e-8b0f-e24454a395ac",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "cd02579d-f505-d2a3-9d25-b759a8cfdd82",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "8224c27a-3063-7057-b95a-f5cc756a9e67",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "0d17b6ed-2722-1095-87fe-87cc23a79262",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7388,
						conditions = 
						{
							
							{
								"b4fc9c64-d16b-40b8-a015-5f481a93439f",
								true,
							},
							
							{
								"f0437824-d26a-f9c8-93f5-d9c7c28eb888",
								true,
							},
							
							{
								"b44a41d5-d1d1-832b-b241-e93122c26cd9",
								true,
							},
							
							{
								"eebd6ecc-60e0-d8b9-b5a5-b526ae1233de",
								true,
							},
							
							{
								"371db8d1-f401-a100-a1b8-e024156517c6",
								true,
							},
							
							{
								"c03a3f10-1a1f-0bca-85d2-b4f6f90e6832",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "WAR Shake It Off",
						uuid = "b8a15693-b479-d4e5-aa4d-9204c6005847",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "40d028bd-a556-4bb3-ab0f-a14400d58579",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "8aa24b73-d214-c64c-a57c-a4f0d6e8d8ba",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "e556cd89-bcd9-8d3c-a47e-f20a7deda98f",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "f0437824-d26a-f9c8-93f5-d9c7c28eb888",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Flash of Steel",
						spellIDList = 
						{
							30284,
							30287,
							30294,
							30321,
							30329,
							30643,
							30651,
							31282,
							31283,
						},
						uuid = "b44a41d5-d1d1-832b-b241-e93122c26cd9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							3,
						},
						name = "Warrior",
						uuid = "eebd6ecc-60e0-d8b9-b5a5-b526ae1233de",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7388,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Shake It Off ready",
						uuid = "371db8d1-f401-a100-a1b8-e024156517c6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 319",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Before enrage",
						uuid = "c03a3f10-1a1f-0bca-85d2-b4f6f90e6832",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "b4fc9c64-d16b-40b8-a015-5f481a93439f",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit] Flash of Steel - WAR Shake It Off",
			uuid = "a340a3fc-8c9b-5b6c-910c-80ff2017c2dc",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "b96bb451-bce3-0cd6-851c-9a77c4d5ee29",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "9c35e89d-4d88-1499-bfca-7a1efca13754",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "f4201dbb-2152-c8b2-bbfc-5234944f4d5c",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "ACR",
						conditions = 
						{
							
							{
								"ccef9577-1e9f-4380-94d0-249ee6326113",
								true,
							},
							
							{
								"2a326423-ef84-0a54-aa1d-7f06c30eb496",
								true,
							},
							
							{
								"5fbf5bfa-6a43-5b37-a9e7-6677535193a3",
								true,
							},
							
							{
								"55eb7820-fa4c-c496-9f44-695e16ccbb08",
								true,
							},
							
							{
								"34857045-a8fc-96f1-a0eb-c8cdb7eda361",
								true,
							},
							
							{
								"15b6852c-4798-a366-bb8b-52c16c7c6795",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						gVar = "ACR_RikuSCH3_Healbar_SacredSoil",
						name = "Sacred Soil - Gladiator",
						uuid = "5a472586-7912-ccfe-9920-21ba236b046e",
						variableTogglesType = 3,
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "6f26d933-0a4f-24d0-9b41-0aea5e917cf9",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "0064600e-a113-1d5a-b0c1-59c150a33186",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "fc0d3d96-b81b-2508-a9b6-08b8a5a80a45",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "2a326423-ef84-0a54-aa1d-7f06c30eb496",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Flash of Steel",
						spellIDList = 
						{
							30284,
							30287,
							30294,
							30321,
							30329,
							30643,
							30651,
							31282,
							31283,
						},
						uuid = "5fbf5bfa-6a43-5b37-a9e7-6677535193a3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 28",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							28,
						},
						name = "Scholar job",
						uuid = "55eb7820-fa4c-c496-9f44-695e16ccbb08",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 188,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Sacred Soil ready",
						uuid = "34857045-a8fc-96f1-a0eb-c8cdb7eda361",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 319",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Before enrage",
						uuid = "15b6852c-4798-a366-bb8b-52c16c7c6795",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "ccef9577-1e9f-4380-94d0-249ee6326113",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit] Flash of Steel - SCH Sacred Soil",
			uuid = "8240cb42-4662-03f0-bb42-1eaf614743c8",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "3b993a1f-0da4-5019-b731-ec472732195c",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "e3352cae-7076-810a-86f9-1d8fdccb911e",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "b67730be-70f5-5e5b-b3ed-494aeeba6a36",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 25868,
						conditions = 
						{
							
							{
								"0fd8a9a2-4076-4418-9d85-78fbfba8eaf3",
								true,
							},
							
							{
								"67cae4f4-e5d5-d50e-9ef3-8422af269f92",
								true,
							},
							
							{
								"0f114935-97e9-925b-b611-da43de265174",
								true,
							},
							
							{
								"e8fb6998-0cd4-0b46-b69a-f68f26cf7807",
								true,
							},
							
							{
								"332666fd-f0d3-b5c4-9ed4-587ac80c4f3a",
								true,
							},
							
							{
								"702b9170-faff-bbb2-adac-169581c02956",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "SCH Expedient",
						uuid = "43c8b993-045f-57ef-a268-a1e41c8453a0",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "812ac653-5c56-0c71-930b-eea85ae64fe2",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "2390d350-5156-a87f-a2be-3ef99ecf0492",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "697279b9-eb7f-e7e0-bc61-ea95f8d031b4",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "67cae4f4-e5d5-d50e-9ef3-8422af269f92",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Flash of Steel",
						spellIDList = 
						{
							30284,
							30287,
							30294,
							30321,
							30329,
							30643,
							30651,
							31282,
							31283,
						},
						uuid = "0f114935-97e9-925b-b611-da43de265174",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 28",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							28,
						},
						name = "Scholar job",
						uuid = "e8fb6998-0cd4-0b46-b69a-f68f26cf7807",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 25868,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Expedient ready",
						uuid = "332666fd-f0d3-b5c4-9ed4-587ac80c4f3a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 319",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Before enrage",
						uuid = "702b9170-faff-bbb2-adac-169581c02956",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "0fd8a9a2-4076-4418-9d85-78fbfba8eaf3",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit] Flash of Steel - SCH Expedient",
			uuid = "479d0a00-967c-d455-887f-df9f5c49b09f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "a0bb1f28-e0c4-282f-b5eb-be0d3795cedf",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "3c1964bd-6c86-17e6-85e5-14ccd7e5e4b8",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "7abc2be4-36e1-5471-95a3-3a26885defb9",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 16012,
						conditions = 
						{
							
							{
								"fa526799-70ce-443f-b75b-237583ab0bcd",
								true,
							},
							
							{
								"e578fb26-8ee4-7fe1-a17c-06fdddfcd14a",
								true,
							},
							
							{
								"528ba64f-afb9-cd52-8590-8eb59b828a9c",
								true,
							},
							
							{
								"5f20a22f-41f1-bdba-be2b-19590dc86abc",
								true,
							},
							
							{
								"5f4296a8-93f0-79fa-ab4b-d35dbb6dcf95",
								true,
							},
							
							{
								"e22d77ca-d9cd-6543-9330-f7f544aae975",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "DNC Shield Samba",
						uuid = "a39a187e-7b7d-c7d0-bb4f-354bb38c0743",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "7ea3886f-fb89-6420-8a2c-2bef781438a8",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "34dcb06b-8e15-809a-8e70-ed1656863d63",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "7795ddfe-627b-3683-ae80-60899279e37d",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "e578fb26-8ee4-7fe1-a17c-06fdddfcd14a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Flash of Steel",
						spellIDList = 
						{
							30284,
							30287,
							30294,
							30321,
							30329,
							30643,
							30651,
							31282,
							31283,
						},
						uuid = "528ba64f-afb9-cd52-8590-8eb59b828a9c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 38",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							38,
						},
						name = "Dancer job",
						uuid = "5f20a22f-41f1-bdba-be2b-19590dc86abc",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16012,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Shield Samba ready",
						uuid = "5f4296a8-93f0-79fa-ab4b-d35dbb6dcf95",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 319",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Before enrage",
						uuid = "e22d77ca-d9cd-6543-9330-f7f544aae975",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "fa526799-70ce-443f-b75b-237583ab0bcd",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit] Flash of Steel - DNC Shield Samba",
			uuid = "05aac361-0d30-d9dc-b0d3-ea353232410a",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "1d8eab37-d293-fc6e-9368-3facbb30b81d",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "73a0fc12-7d23-d975-8909-ee74a7816cc0",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "7cfa4bcf-5ce6-8aaa-9fc2-66459b677014",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7535,
						conditions = 
						{
							
							{
								"f74d59e1-9b44-46fe-81b0-c8121b2acee6",
								true,
							},
							
							{
								"d4aa7c61-32e9-4b13-8427-841929453a7b",
								true,
							},
							
							{
								"d991f13f-1f97-76be-a7d0-10ae977fe02c",
								true,
							},
							
							{
								"dbe3ba64-be83-8ecc-a949-e5159764bfee",
								true,
							},
							
							{
								"9584a35f-bd4e-8ea1-9668-450b1194b7a2",
								true,
							},
							
							{
								"27db1125-16c2-53a4-b610-8fb3dd4ec9bf",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Tank Reprisal",
						targetType = "Event Entity",
						uuid = "a6f79fc4-b232-ee1e-9f5a-fd9a73fda77a",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "4323e957-6483-f249-9552-ef3cf7490175",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "075b5dfd-fcbb-d072-b21f-23cbedbe1691",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "77a370a8-740f-8c20-b848-47f69a427e47",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "d4aa7c61-32e9-4b13-8427-841929453a7b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Sculptor's Passion",
						spellIDList = 
						{
							30282,
							30316,
							30638,
							31219,
							31220,
						},
						uuid = "d991f13f-1f97-76be-a7d0-10ae977fe02c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							1,
							3,
							32,
							37,
						},
						name = "Tank jobs",
						uuid = "dbe3ba64-be83-8ecc-a949-e5159764bfee",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7535,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Reprisal ready",
						uuid = "9584a35f-bd4e-8ea1-9668-450b1194b7a2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local entity = TensorCore.mGetEntity(eventArgs.entityID)\nreturn entity ~= nil and entity.targetable",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Boss targetable",
						uuid = "27db1125-16c2-53a4-b610-8fb3dd4ec9bf",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "f74d59e1-9b44-46fe-81b0-c8121b2acee6",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit] Sculptor's Passion - Tank Reprisal",
			uuid = "64321232-029f-7cc1-8792-5b196a677b28",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "7822d762-41aa-64ae-b996-36c9888020be",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "8635ba62-b02b-27bd-9827-bdf9ee2fabbc",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "134d099b-58c8-8407-ac38-70199970e97d",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "ACR",
						conditions = 
						{
							
							{
								"28313720-f4fa-4226-83f3-910eb7c9513d",
								true,
							},
							
							{
								"2a11ccd3-d895-726b-983e-6d3a018f07c4",
								true,
							},
							
							{
								"f4d13849-982d-5267-806a-ddaf8cbc8292",
								true,
							},
							
							{
								"4cc78ac9-54e0-13ff-8dbb-539174622b52",
								true,
							},
							
							{
								"d0df3957-d670-6f6a-b697-ca24387f3783",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						gVar = "ACR_RikuSCH3_Healbar_SacredSoil",
						name = "Sacred Soil - Gladiator",
						uuid = "2c33151b-6408-582c-8deb-d9dd075ad757",
						variableTogglesType = 3,
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "8d5b3f4e-c633-8cde-93ee-91c9151133ae",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "cf7d1e41-cd68-b54b-ab97-3870ec2122f9",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "0c8ac1d0-11ac-472d-961b-a2f794b2c7b9",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "2a11ccd3-d895-726b-983e-6d3a018f07c4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Sculptor's Passion",
						spellIDList = 
						{
							30282,
							30316,
							30638,
							31219,
							31220,
						},
						uuid = "f4d13849-982d-5267-806a-ddaf8cbc8292",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 28",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							28,
						},
						name = "Scholar job",
						uuid = "4cc78ac9-54e0-13ff-8dbb-539174622b52",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 188,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Sacred Soil ready",
						uuid = "d0df3957-d670-6f6a-b697-ca24387f3783",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "28313720-f4fa-4226-83f3-910eb7c9513d",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit] Sculptor's Passion - SCH Sacred Soil",
			uuid = "f58236db-1049-ec44-88de-54b5aa2e1dcb",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "6b303600-5c29-5a81-be9a-ed2b1f3e2cb3",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "88d515cd-cf75-9585-885a-f7977d9f7d67",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "9243716a-619b-28f7-b1e7-97d8c3fd87bb",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 16538,
						conditions = 
						{
							
							{
								"aee884b8-0666-4b7d-a17c-2032418fcbd9",
								true,
							},
							
							{
								"31c61223-652f-2363-aea9-62efd9562b44",
								true,
							},
							
							{
								"be7b3193-8bb7-344d-b8a7-58809e0b5d48",
								true,
							},
							
							{
								"d1eded90-1909-47be-b537-1cfac03e611e",
								true,
							},
							
							{
								"b5c6a5d5-9b00-daff-8222-922892230d7c",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "SCH Fey Illumination",
						uuid = "0691b285-8914-bf03-a351-d4bbd96ea83d",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "9d3892e9-20e0-30fd-92e9-d89cb27fd21b",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "a3fb8856-b4dd-8103-ab44-7fa36f000528",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "c5f4c78f-96c4-3632-8769-03264097f905",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "31c61223-652f-2363-aea9-62efd9562b44",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Sculptor's Passion",
						spellIDList = 
						{
							30282,
							30316,
							30638,
							31219,
							31220,
						},
						uuid = "be7b3193-8bb7-344d-b8a7-58809e0b5d48",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 28",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							28,
						},
						name = "Scholar job",
						uuid = "d1eded90-1909-47be-b537-1cfac03e611e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16538,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Fey Illumination ready",
						uuid = "b5c6a5d5-9b00-daff-8222-922892230d7c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "aee884b8-0666-4b7d-a17c-2032418fcbd9",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit] Sculptor's Passion - SCH Fey Illumination",
			uuid = "4cc0472c-70b0-1c14-a8e4-b70005c9103e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "f8223b43-90b4-4daa-9c85-6992c35d02e8",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "211cd965-5c02-4eb6-9bab-a6c5d825be5d",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "c391accf-86e7-e989-80c0-e1d1cdb2342c",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7535,
						conditions = 
						{
							
							{
								"3d6f8935-cd47-4a6d-adae-0d959740b121",
								true,
							},
							
							{
								"f9fb2f43-dd58-e316-8b63-13345c28e5c2",
								true,
							},
							
							{
								"8351648f-680a-ae23-8b60-cea2acf7eaae",
								true,
							},
							
							{
								"14a287b9-0fb8-b510-b082-c64bca37440c",
								true,
							},
							
							{
								"dda31306-bc88-ed6c-af79-b5d0c887cef8",
								true,
							},
							
							{
								"cff5163c-b89a-a41d-aff4-f3c8d1b31c41",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Tank Reprisal",
						targetType = "Event Entity",
						uuid = "8d8b0ed4-f727-23a0-b9eb-a7e76912c1d9",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "709f5858-b856-70bf-83a4-dbf2b8e139bc",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "42ab771a-106f-a6dd-8fec-2162859292a9",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "1164e2cf-f87a-7781-8818-93b113e33b06",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "f9fb2f43-dd58-e316-8b63-13345c28e5c2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Mighty Smite",
						spellIDList = 
						{
							30295,
							30322,
							30644,
						},
						uuid = "8351648f-680a-ae23-8b60-cea2acf7eaae",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							1,
							3,
							32,
							37,
						},
						name = "Tank jobs",
						uuid = "14a287b9-0fb8-b510-b082-c64bca37440c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7535,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Reprisal ready",
						uuid = "dda31306-bc88-ed6c-af79-b5d0c887cef8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local entity = TensorCore.mGetEntity(eventArgs.entityID)\nreturn entity ~= nil and entity.targetable",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Boss targetable",
						uuid = "cff5163c-b89a-a41d-aff4-f3c8d1b31c41",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "3d6f8935-cd47-4a6d-adae-0d959740b121",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit] Mighty Smite - Tank Reprisal",
			uuid = "eda0e096-096b-9a92-8c5c-ef0c3002b186",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "92c3e55b-0395-75e1-b79f-0b76d36c56ac",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "16d79c61-f430-7e2b-959e-937c11a1cca4",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "3b845c3c-4f84-0173-8b23-148c5ded5cb8",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7549,
						conditions = 
						{
							
							{
								"6fd908ad-8a54-4809-8073-5cbf29db2a7b",
								true,
							},
							
							{
								"364ade11-1eff-7d18-bd0a-366b1d3ba7b6",
								true,
							},
							
							{
								"f2b63664-50b0-edf4-a54b-8bd0467c72f5",
								true,
							},
							
							{
								"05ca63ed-1fe1-e40b-b527-cefc1e2d105b",
								true,
							},
							
							{
								"30f57e04-7187-2803-b1e5-a60501ea198d",
								true,
							},
							
							{
								"1481d0e0-cd7d-0163-aae6-7615bdb925d6",
								true,
							},
							
							{
								"3e772bbb-15b9-be95-8987-f5cc9eb19d9f",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Melee Feint",
						targetType = "Event Entity",
						uuid = "9c3766a8-cf30-f145-99d7-2bb0d34bd9c7",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "4994b659-661d-712c-92b4-f88508d4d931",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "9d150cc9-7b1c-7a73-91cf-21bc4694fe70",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "3d9def18-5f17-20b0-a9be-cad4f0676eb6",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "364ade11-1eff-7d18-bd0a-366b1d3ba7b6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Mighty Smite",
						spellIDList = 
						{
							30295,
							30322,
							30644,
						},
						uuid = "f2b63664-50b0-edf4-a54b-8bd0467c72f5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 20 or job == 22 or job == 30 or job == 34 or job == 39 or job == 41",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							2,
							4,
							29,
							34,
							39,
							41,
						},
						name = "Melee jobs",
						uuid = "05ca63ed-1fe1-e40b-b527-cefc1e2d105b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7549,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Feint ready",
						uuid = "1481d0e0-cd7d-0163-aae6-7615bdb925d6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local entity = TensorCore.mGetEntity(eventArgs.entityID)\nreturn entity ~= nil and entity.targetable",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Boss targetable",
						uuid = "3e772bbb-15b9-be95-8987-f5cc9eb19d9f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local duration = tonumber(eventArgs.channelTimeMax)\nif duration == nil or duration <= 0 then\n    return true\nend\n-- Time left comes from the caster's own cast bar.\nlocal caster = TensorCore.mGetEntity(eventArgs.entityID)\nlocal cast = caster and caster.castinginfo\nif not cast or cast.channelingid ~= eventArgs.spellID then return false end\nreturn duration - cast.channeltime <= 1.25",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Near cast end",
						uuid = "30f57e04-7187-2803-b1e5-a60501ea198d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "6fd908ad-8a54-4809-8073-5cbf29db2a7b",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit] Mighty Smite - Melee Feint",
			uuid = "e3c037ed-6644-ddeb-9845-1e701e81e5a1",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "2a5c2ca3-5e95-41f7-8a18-fcc526780f30",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "35cbca94-c526-7702-addf-267b166ada13",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "e92b8f34-b8ba-c582-9f25-333e75e909fe",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 44,
						conditions = 
						{
							
							{
								"62d96bb7-6c08-1d94-b72f-e6279af1d126",
								true,
							},
							
							{
								"b706e0a2-3159-c318-b94c-fbd0e5fe25a6",
								true,
							},
							
							{
								"66151f1e-a4a5-3720-9100-ada2902265f9",
								true,
							},
							
							{
								"cedaf5e8-0804-db1c-ad7b-1e6d916660c0",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "WAR Vengeance",
						uuid = "11b9d4e1-c37d-1884-9144-63d8693fd184",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "e095e780-646a-a249-bf7e-c50083b0980a",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "25ceb94c-e3a2-d3f0-a19d-1e1cd68e83bc",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "4d4d2743-61a9-e082-8fc4-796513617ee4",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "62d96bb7-6c08-1d94-b72f-e6279af1d126",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Mighty Smite",
						spellIDList = 
						{
							30295,
							30322,
							30644,
						},
						uuid = "b706e0a2-3159-c318-b94c-fbd0e5fe25a6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							3,
						},
						name = "Warrior",
						uuid = "66151f1e-a4a5-3720-9100-ada2902265f9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 44,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Vengeance ready",
						uuid = "cedaf5e8-0804-db1c-ad7b-1e6d916660c0",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit] Mighty Smite - WAR Vengeance",
			uuid = "88e7d005-ddb4-4eea-b33a-19faaf971df5",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "996223b0-0241-671c-8e9e-38c28cfcff28",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "8c87a82c-17f5-dfe9-83e7-38e65f13f3b0",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "bfca2db2-9d95-b568-9543-46b1480d0583",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7531,
						conditions = 
						{
							
							{
								"add11fab-4a1b-9064-8a3c-cc586d3a4a96",
								true,
							},
							
							{
								"73524f03-af24-9ac7-9287-5d64f6ae684e",
								true,
							},
							
							{
								"c63e86b6-4979-ef4a-bbbd-b19599cf453d",
								true,
							},
							
							{
								"14dbd1b2-c72b-8710-bc19-7bef24cc834a",
								true,
							},
							
							{
								"8fa4a429-ee97-62cb-9952-01d8ba47a36d",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "WAR Rampart fallback",
						uuid = "095dc540-b559-2d99-99bf-b655b033f852",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "d6e5ab71-7d4a-1889-8d81-66681167f88e",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "5f9afed4-7829-529b-ad3f-faca9c5f1754",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "3b13d391-fe62-5ae4-bc17-7fadfe5d92ee",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "add11fab-4a1b-9064-8a3c-cc586d3a4a96",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Mighty Smite",
						spellIDList = 
						{
							30295,
							30322,
							30644,
						},
						uuid = "73524f03-af24-9ac7-9287-5d64f6ae684e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							3,
						},
						name = "Warrior",
						uuid = "c63e86b6-4979-ef4a-bbbd-b19599cf453d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7531,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Rampart ready",
						uuid = "14dbd1b2-c72b-8710-bc19-7bef24cc834a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 44,
						category = "Self",
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Vengeance unavailable",
						uuid = "8fa4a429-ee97-62cb-9952-01d8ba47a36d",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit] Mighty Smite - WAR Rampart fallback",
			uuid = "bb7e6b72-1e3b-eee5-85b4-3ac6774c4b2b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "a512f7bc-2550-1fa2-8564-e363b4fabfa3",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "58e81523-ea4d-ea75-bfd1-c97449bbaf1b",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "088bdc10-f6a2-b45e-8973-0d05ebcf8d97",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7535,
						conditions = 
						{
							
							{
								"48db94a8-aeb3-4c17-9ff0-d7e9d96f9a14",
								true,
							},
							
							{
								"e99da686-5352-28a5-ba54-6edec387efa5",
								true,
							},
							
							{
								"2825ee6d-c974-0bdf-8267-d6b25edf849c",
								true,
							},
							
							{
								"15f1cf37-693f-b79f-93fc-2bda5f9c8174",
								true,
							},
							
							{
								"8f7f099a-96e7-5c8d-b600-9d08e4d3297b",
								true,
							},
							
							{
								"3c793d9e-5390-dd06-b46c-a87f686ee6a5",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Tank Reprisal",
						targetType = "Event Entity",
						uuid = "83a54fc7-62fe-f998-a34d-638e02fed692",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "c3881d85-24df-05e7-83c8-1ef6b9209f01",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "ef7255e6-6b63-7552-8d5e-68f43f4edf47",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "a214ed76-63a2-8b73-a462-5d819ce50ef6",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "e99da686-5352-28a5-ba54-6edec387efa5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Nothing Beside Remains",
						spellIDList = 
						{
							30347,
							30348,
							30652,
							30653,
						},
						uuid = "2825ee6d-c974-0bdf-8267-d6b25edf849c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							1,
							3,
							32,
							37,
						},
						name = "Tank jobs",
						uuid = "15f1cf37-693f-b79f-93fc-2bda5f9c8174",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7535,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Reprisal ready",
						uuid = "8f7f099a-96e7-5c8d-b600-9d08e4d3297b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local entity = TensorCore.mGetEntity(eventArgs.entityID)\nreturn entity ~= nil and entity.targetable",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Boss targetable",
						uuid = "3c793d9e-5390-dd06-b46c-a87f686ee6a5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "48db94a8-aeb3-4c17-9ff0-d7e9d96f9a14",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit] Nothing Beside Remains - Tank Reprisal",
			uuid = "45212271-61bd-2ac3-8a19-3d92f90b8eda",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "34b5757f-8f92-2b1e-bff2-1b64b6cb1c4b",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "9d914eb3-e015-adef-adda-ce1e220870cc",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "95f79634-494e-cd01-847e-3359de0dfc77",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "ACR",
						conditions = 
						{
							
							{
								"245da053-c930-4557-8f2e-1dc396dfa027",
								true,
							},
							
							{
								"f7e9738b-ea6c-b2bd-b488-093d4bc9a9c1",
								true,
							},
							
							{
								"944fbc52-f238-ec66-b07d-b03368fd5595",
								true,
							},
							
							{
								"66943017-d983-3885-94ad-d4a84da71a01",
								true,
							},
							
							{
								"a923e778-263d-71d4-a867-de4b38c54f6d",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						gVar = "ACR_RikuSCH3_Healbar_SacredSoil",
						name = "Sacred Soil - Gladiator",
						uuid = "f99db521-487f-08d8-a056-fb8117f8b1cc",
						variableTogglesType = 3,
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "73ecc3c0-b775-c2fb-b0da-bda698d653ae",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "69bc4da2-b11d-f125-9703-773dbff71157",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "263014de-1ad3-80e5-9efd-40f428ae29cd",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "f7e9738b-ea6c-b2bd-b488-093d4bc9a9c1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Nothing Beside Remains",
						spellIDList = 
						{
							30347,
							30348,
							30652,
							30653,
						},
						uuid = "944fbc52-f238-ec66-b07d-b03368fd5595",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 28",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							28,
						},
						name = "Scholar job",
						uuid = "66943017-d983-3885-94ad-d4a84da71a01",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 188,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Sacred Soil ready",
						uuid = "a923e778-263d-71d4-a867-de4b38c54f6d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "245da053-c930-4557-8f2e-1dc396dfa027",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit] Nothing Beside Remains - SCH Sacred Soil",
			uuid = "78136968-65a0-d7ba-aa6b-3c5a8602b506",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "82f6d8b7-431c-57a9-aaa6-913eb0affa63",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "aefb68a0-aebc-eb3b-9fd5-e49d7d724368",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "c1b63ca0-6c10-d115-ac83-b7c0c6e67b87",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "ACR",
						conditions = 
						{
							
							{
								"e59f86e9-a95b-48fa-9f81-854025f42934",
								true,
							},
							
							{
								"094716ae-c9ab-20a9-a44d-5832923ccfcc",
								true,
							},
							
							{
								"55155d80-da3f-405a-befa-c8ed48b1a0a0",
								true,
							},
							
							{
								"900b924b-e011-277b-acae-005ab745095e",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						gVar = "ACR_RikuSCH3_Healbar_SacredSoil",
						name = "Sacred Soil - Towers",
						uuid = "ed78cad5-34f5-eaa5-89a0-196db90e5b20",
						variableTogglesType = 3,
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "b70a18b7-edee-8f47-a140-59eb7a7f21cb",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "ff90f4f5-719a-a321-a834-71b3d1b9a664",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "ac1c185f-8efe-8c2a-b639-be9df48aed56",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "e59f86e9-a95b-48fa-9f81-854025f42934",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Colossal Wreck",
						spellIDList = 
						{
							30313,
							30635,
						},
						uuid = "094716ae-c9ab-20a9-a44d-5832923ccfcc",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							28,
						},
						name = "Scholar",
						uuid = "55155d80-da3f-405a-befa-c8ed48b1a0a0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 188,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "SCH Sacred Soil ready",
						uuid = "900b924b-e011-277b-acae-005ab745095e",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			enabled = false,
			eventType = 3,
			name = "[Mit] Colossal Wreck - SCH Sacred Soil (disabled: tower spread)",
			uuid = "6b5d6e65-3049-5f78-bf94-6c8f7c6b3fad",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "91127732-d315-241a-b9b9-984ca3f1bd23",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "f8bd0e3a-86a4-6387-891c-2cef0dd55dbb",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "a2d10fc7-e842-e685-b0bd-82b19d6ba883",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7388,
						conditions = 
						{
							
							{
								"518feeae-fa18-5435-a34c-c6227a6e05d4",
								true,
							},
							
							{
								"6f0ba2db-a588-d145-a365-76e53968f25e",
								true,
							},
							
							{
								"41cf7298-fc4f-becd-835b-037fca20fee8",
								true,
							},
							
							{
								"9d42eed3-967c-b6b8-ad8a-eba92a79c11b",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "WAR Shake It Off",
						uuid = "70c50a01-58ff-be50-9e6a-4636d1375141",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "1f03a153-3835-0ed9-b254-7ba95d28e680",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "8f017726-e8cd-4eb6-b3bf-b70c3f710311",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "e6c5267b-bfc4-631f-b19f-131598f5a8a0",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "518feeae-fa18-5435-a34c-c6227a6e05d4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Colossal Wreck",
						spellIDList = 
						{
							30313,
							30635,
						},
						uuid = "6f0ba2db-a588-d145-a365-76e53968f25e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							3,
						},
						name = "Warrior",
						uuid = "41cf7298-fc4f-becd-835b-037fca20fee8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7388,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "WAR Shake It Off ready",
						uuid = "9d42eed3-967c-b6b8-ad8a-eba92a79c11b",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit] Colossal Wreck - WAR Shake It Off",
			uuid = "c4902660-6613-1bba-9e3e-66d973aee738",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "c5abd16f-b51e-7bf4-b742-0f40013ed459",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "7053fb37-763b-7e03-a2a3-76c1aa52bff0",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "ffec519e-5bf3-cd0e-91a1-82449b931037",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 16012,
						conditions = 
						{
							
							{
								"73a6dfe3-6975-4d1a-ac46-b95491cce814",
								true,
							},
							
							{
								"a7131293-fb57-5e45-b300-d1784e8693a7",
								true,
							},
							
							{
								"c6c8f0f2-a6b5-b55e-be42-f47116cb8900",
								true,
							},
							
							{
								"acdc9919-2ce7-4a60-b5ef-5b5532b0dc86",
								true,
							},
							
							{
								"a082d46c-65d1-72a8-bfad-b3aba5bd35bd",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "DNC Shield Samba",
						uuid = "db5fc130-6f12-ff22-a8d7-f2f96dfb1137",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "6e528cb4-bac8-7949-a358-8bedd98a45fa",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "3143d545-74f5-7bd4-926a-6a00937ce8be",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "ec7da21c-1925-02f2-9546-9b526f929015",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "a7131293-fb57-5e45-b300-d1784e8693a7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Colossal Wreck",
						spellIDList = 
						{
							30313,
							30635,
						},
						uuid = "c6c8f0f2-a6b5-b55e-be42-f47116cb8900",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 38",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							38,
						},
						name = "Dancer job",
						uuid = "acdc9919-2ce7-4a60-b5ef-5b5532b0dc86",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16012,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "DNC Shield Samba ready",
						uuid = "a082d46c-65d1-72a8-bfad-b3aba5bd35bd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "73a6dfe3-6975-4d1a-ac46-b95491cce814",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit] Colossal Wreck - DNC Shield Samba",
			uuid = "b6861059-a46c-f68c-b33d-837a877622ac",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "1e9ca683-bb62-e3ed-b03c-5bf2ea589a71",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "a89dd35e-c7f5-08d6-a917-c349453290ec",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "8ac428f2-06ac-a1b1-bfe0-ec606b70f304",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 16015,
						conditions = 
						{
							
							{
								"54ac1666-d3a1-4cf1-b8b8-f3e63d5d4a9f",
								true,
							},
							
							{
								"a56f9dcd-19e2-5fa2-bcb1-ba46e62266a1",
								true,
							},
							
							{
								"0218296e-c917-a1bc-9262-12065a32029f",
								true,
							},
							
							{
								"3f017f16-9c9d-35c9-9a13-f9486d3ffddf",
								true,
							},
							
							{
								"680c2496-c484-4ddd-9a69-348ec8263821",
								true,
							},
							
							{
								"52e73958-86fd-d357-9342-aad694156ad4",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "DNC Curing Waltz",
						uuid = "9e5af1ee-3486-4500-8aa4-679800ac8a31",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "ec20a582-943d-6749-88d7-3be5e557cabd",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "ed8d479f-42e9-5c5c-8cd7-e7d4fb2ccee1",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "9e49bbd2-51b7-f8e4-8280-dc96f2420f7e",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "a56f9dcd-19e2-5fa2-bcb1-ba46e62266a1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Raidwide damage",
						spellIDList = 
						{
							30284,
							30287,
							30294,
							30321,
							30329,
							30643,
							30651,
							31282,
							31283,
							30282,
							30316,
							30638,
							31219,
							31220,
							30347,
							30348,
							30652,
							30653,
						},
						uuid = "0218296e-c917-a1bc-9262-12065a32029f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 38",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							38,
						},
						name = "Dancer job",
						uuid = "3f017f16-9c9d-35c9-9a13-f9486d3ffddf",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16015,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Curing Waltz ready",
						uuid = "680c2496-c484-4ddd-9a69-348ec8263821",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 319",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Before enrage",
						uuid = "52e73958-86fd-d357-9342-aad694156ad4",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "54ac1666-d3a1-4cf1-b8b8-f3e63d5d4a9f",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 2,
			name = "[Heal] Gladiator of Sil'dih - Curing Waltz",
			uuid = "6a60a3c6-ca4e-ffcc-890a-6c059f85e1d1",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "4f275744-226e-36b7-9f33-c85daf3f49c6",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "338c27d7-7b44-8984-884b-73c43c14d48e",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "84ef019b-eed1-13ea-a585-fa97d18b2e8e",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 16537,
						conditions = 
						{
							
							{
								"76215d37-f2d2-44ff-9392-0c9c7d6aa7b4",
								true,
							},
							
							{
								"0301c3c5-5f72-3015-acbf-4ab0fd83768b",
								true,
							},
							
							{
								"909979d2-4fae-08e1-885b-393ff826df82",
								true,
							},
							
							{
								"007a64ea-566c-0abf-9904-6a1a89f7ca25",
								true,
							},
							
							{
								"e7bdb639-f016-2e73-97e6-d1d492555a35",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "SCH Whispering Dawn",
						uuid = "3c070f25-655c-f8f1-8163-0f329e4240c0",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "24e21954-16d6-c363-981e-5e894ab18fa6",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "e7bb83bc-0009-07d4-a336-4c8356d80d1d",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "0d89d3b7-53ee-9818-8835-de716504d7bc",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "0301c3c5-5f72-3015-acbf-4ab0fd83768b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Sculptor / tower setup",
						spellIDList = 
						{
							30282,
							30316,
							30638,
							31219,
							31220,
							30313,
							30635,
						},
						uuid = "909979d2-4fae-08e1-885b-393ff826df82",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 28",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							28,
						},
						name = "Scholar job",
						uuid = "007a64ea-566c-0abf-9904-6a1a89f7ca25",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16537,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Whispering Dawn ready",
						uuid = "e7bdb639-f016-2e73-97e6-d1d492555a35",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "76215d37-f2d2-44ff-9392-0c9c7d6aa7b4",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit/Heal] Gladiator of Sil'dih - SCH Whispering Dawn",
			uuid = "acc6d955-8d10-9a0b-b862-b85476a6f479",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "47c9e791-1555-1932-842c-d557121e9ba8",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "3cdbdf2f-0e3e-f993-97f2-818f299f95d2",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "4b50fb7f-e6c9-beef-809f-8630f553534b",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7437,
						conditions = 
						{
							
							{
								"56e7e94e-f761-4feb-9b03-1cb08ce2566a",
								true,
							},
							
							{
								"019db9db-c745-d311-ad3e-a4d6686da0bc",
								true,
							},
							
							{
								"e2cb191e-a5af-fe0b-b82d-f59a752660ac",
								true,
							},
							
							{
								"8435f515-8d3f-de6a-89c2-35d13d941fb5",
								true,
							},
							
							{
								"6ec917dc-9236-aab7-800b-2e05b9017492",
								true,
							},
							
							{
								"c16cbec3-dde4-c6be-af59-2718609b162b",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "SCH Aetherpact",
						targetType = "Event Target",
						uuid = "459d3675-09f6-af8e-b61b-3167dafc2df1",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "f5397b7a-fc01-887a-a6ae-74c9a1316314",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "585c65d0-809d-15c3-9ffe-8b49807259c0",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "fc976e01-a3dc-90f0-a990-deed35648424",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "019db9db-c745-d311-ad3e-a4d6686da0bc",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Mighty Smite",
						spellIDList = 
						{
							30295,
							30322,
							30644,
						},
						uuid = "e2cb191e-a5af-fe0b-b82d-f59a752660ac",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 28",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							28,
						},
						name = "Scholar job",
						uuid = "8435f515-8d3f-de6a-89c2-35d13d941fb5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 6,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						gaugeIndex = 2,
						gaugeValue = 10,
						name = "Fey Gauge (10+)",
						uuid = "6ec917dc-9236-aab7-800b-2e05b9017492",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7437,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Aetherpact ready",
						uuid = "c16cbec3-dde4-c6be-af59-2718609b162b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "56e7e94e-f761-4feb-9b03-1cb08ce2566a",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit/Utility] Mighty Smite - SCH Aetherpact",
			uuid = "ec1ea49c-df34-4fb4-8ffc-984af38fc5f6",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "0d2af478-148c-aab5-9bc5-36ad22218a86",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "c9b8b4f5-856b-4077-a778-e952535ced87",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "a7df5506-5d1c-8f0b-bb4d-2abaf090ee4c",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 16543,
						conditions = 
						{
							
							{
								"18a03978-994d-4d20-8d2a-65e45e5f4518",
								true,
							},
							
							{
								"2a0f5e1e-4414-9624-afb2-8ef6cfbeef53",
								true,
							},
							
							{
								"6274471b-75b3-06e2-a4cf-85a845390c2d",
								true,
							},
							
							{
								"938c7c9c-bfc2-7a2b-9c41-2f0d7e2a3d76",
								true,
							},
							
							{
								"5652ffad-fb89-4d85-b5a8-0ee53ad40120",
								true,
							},
							
							{
								"2841d830-168e-1755-8067-71c839ae94ce",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "SCH Fey Blessing",
						uuid = "ea207656-e4df-7d24-8691-38a642ab395a",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "60035dfb-02e2-fdcc-a1b5-c331ddf710e2",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "4ce7bb22-9ab1-af63-85c3-2667c91c7023",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "93f7701e-db00-4f7b-a3b5-ddba39f731c8",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "2a0f5e1e-4414-9624-afb2-8ef6cfbeef53",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Flash / Nothing",
						spellIDList = 
						{
							30284,
							30287,
							30294,
							30321,
							30329,
							30643,
							30651,
							31282,
							31283,
							30347,
							30348,
							30652,
							30653,
						},
						uuid = "6274471b-75b3-06e2-a4cf-85a845390c2d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 28",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							28,
						},
						name = "Scholar job",
						uuid = "938c7c9c-bfc2-7a2b-9c41-2f0d7e2a3d76",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16543,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Fey Blessing ready",
						uuid = "5652ffad-fb89-4d85-b5a8-0ee53ad40120",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer >= 140 and TensorReactions_CurrentCombatTimer < 319",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Blessing window (2:20-5:19)",
						uuid = "2841d830-168e-1755-8067-71c839ae94ce",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "18a03978-994d-4d20-8d2a-65e45e5f4518",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Heal] Gladiator of Sil'dih - SCH Fey Blessing",
			uuid = "150ebcff-793e-d213-9482-8b4270bc3702",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "a7b98265-1747-320d-b472-0edf64a990f0",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "5adeb027-f599-9d1e-8130-3065484472af",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "5458e69c-f8de-c935-9dd9-322e28d1e424",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 3540,
						conditions = 
						{
							
							{
								"45661c90-de35-4872-9824-78bbf0045d08",
								true,
							},
							
							{
								"782ef937-b652-5287-a4f4-d4604c3b5942",
								true,
							},
							
							{
								"0e573d6f-7398-2855-a7da-79a867bdc50f",
								true,
							},
							
							{
								"5f7f6c26-012f-cc4a-a4ef-dcffc3ffb64a",
								true,
							},
							
							{
								"e3939ba4-e8cc-0742-a017-31000b20f2ad",
								true,
							},
							
							{
								"3b55548b-bfa1-8d8b-a46a-170a9d50b7fa",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Divine Veil",
						uuid = "f31dc0dd-a133-4c49-8702-a0c419485ca0",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "abe243f5-cb59-3a63-b704-228fdd4b01e7",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "ded0d6a9-2429-9fc7-b7e4-d91c6fa5c58c",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "c41c984b-22c4-aa52-90aa-8df6eebd5ba7",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "782ef937-b652-5287-a4f4-d4604c3b5942",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Flash of Steel",
						spellIDList = 
						{
							30284,
							30287,
							30294,
							30321,
							30329,
							30643,
							30651,
							31282,
							31283,
						},
						uuid = "0e573d6f-7398-2855-a7da-79a867bdc50f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							19,
						},
						name = "Paladin",
						uuid = "5f7f6c26-012f-cc4a-a4ef-dcffc3ffb64a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 3540,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Divine Veil ready",
						uuid = "e3939ba4-e8cc-0742-a017-31000b20f2ad",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 319",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Before enrage",
						uuid = "3b55548b-bfa1-8d8b-a46a-170a9d50b7fa",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "45661c90-de35-4872-9824-78bbf0045d08",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit] Flash of Steel - Divine Veil",
			uuid = "3a2a2098-2ae0-d581-8ec7-34fc1564ad6f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "b6d656bc-cbb9-ae16-8892-bb4c3cb9a8cb",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "6f72da6a-17bf-8146-92d5-bbe4024a049d",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "c8d3fa0e-ee4a-47a2-9688-6d07f57bb5d8",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 16160,
						conditions = 
						{
							
							{
								"1c58d0fc-476d-411e-a96c-11eafe416976",
								true,
							},
							
							{
								"96ef73b0-d94f-36ab-b626-04135e3772a3",
								true,
							},
							
							{
								"0017a3be-bc8e-73d6-8329-3a3d492f3f2b",
								true,
							},
							
							{
								"abacd1c8-8895-1f3b-a559-e23958f34daf",
								true,
							},
							
							{
								"5b731a16-bf5a-e93c-91c7-7f81efd6c8ca",
								true,
							},
							
							{
								"e6268279-d61d-1beb-a373-b890db18956c",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Heart of Light",
						uuid = "ae5e75ee-40ed-3487-a0dc-7c646e7d657a",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "24a3d1fc-ec2e-6350-b5dd-e26083ef2453",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "2439f514-85d0-e07f-9803-a53bb5828b3e",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "31932f3b-784b-bcea-b4e3-e716fe25e20c",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "96ef73b0-d94f-36ab-b626-04135e3772a3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Flash of Steel",
						spellIDList = 
						{
							30284,
							30287,
							30294,
							30321,
							30329,
							30643,
							30651,
							31282,
							31283,
						},
						uuid = "0017a3be-bc8e-73d6-8329-3a3d492f3f2b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							37,
						},
						name = "Gunbreaker",
						uuid = "abacd1c8-8895-1f3b-a559-e23958f34daf",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16160,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Heart of Light ready",
						uuid = "5b731a16-bf5a-e93c-91c7-7f81efd6c8ca",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 319",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Before enrage",
						uuid = "e6268279-d61d-1beb-a373-b890db18956c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "1c58d0fc-476d-411e-a96c-11eafe416976",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit] Flash of Steel - Heart of Light",
			uuid = "02e1818b-82db-e3bb-ad1e-524caedf48a0",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "070b3983-de37-93a5-b783-eefa42735a15",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "036d6121-eef8-12cc-ba8d-bc1fc72946bd",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "e2901724-d5ff-cfb7-813c-676b5a48c2d7",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 16471,
						conditions = 
						{
							
							{
								"b67dd567-f08b-4706-ad6e-8a8a4b1d7ce4",
								true,
							},
							
							{
								"474c8b75-de50-3f45-918d-f3b952e27100",
								true,
							},
							
							{
								"993062d0-48c7-ca7b-b0e7-a8d43281d38a",
								true,
							},
							
							{
								"ab99eeff-46b5-5a88-9c39-c88563395c1a",
								true,
							},
							
							{
								"806e202b-c245-ff42-8a7c-a11c9dfd2284",
								true,
							},
							
							{
								"2e316f10-bb3a-c5ed-8c79-de8f5f82255c",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Dark Missionary",
						uuid = "508b6398-d3a2-5e15-b019-2a8c0b4527e2",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "942cf15e-3d1e-e719-af18-8c82b8118e37",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "54cc088f-84b4-b624-82d4-85679ee3e1d7",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Gladiator of Sil'dih",
						uuid = "8a211339-0e5a-a10b-aa61-548dd2d8fa61",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "474c8b75-de50-3f45-918d-f3b952e27100",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Flash of Steel",
						spellIDList = 
						{
							30284,
							30287,
							30294,
							30321,
							30329,
							30643,
							30651,
							31282,
							31283,
						},
						uuid = "993062d0-48c7-ca7b-b0e7-a8d43281d38a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						jobIDList = 
						{
							32,
						},
						name = "Dark Knight",
						uuid = "ab99eeff-46b5-5a88-9c39-c88563395c1a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16471,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Dark Missionary ready",
						uuid = "806e202b-c245-ff42-8a7c-a11c9dfd2284",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 319",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
						name = "Before enrage",
						uuid = "2e316f10-bb3a-c5ed-8c79-de8f5f82255c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "b67dd567-f08b-4706-ad6e-8a8a4b1d7ce4",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Gladiator of Sil'dih",
			eventType = 3,
			name = "[Mit] Flash of Steel - Dark Missionary",
			uuid = "5bc2f4f2-cb58-6b2c-81a2-4a846afcb4c0",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Sildihn criterion/Mitigations",
			name = "Zeless Gah",
			uuid = "dca094b4-4b1a-ec7b-9b09-677ec28d3704",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "7d048d29-346c-94a4-a561-9a3566289d72",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Zeless Gah",
						uuid = "109edc2d-e92f-a07d-be0c-93eb00823ef6",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7549,
						conditions = 
						{
							
							{
								"f557a14b-70ef-0a15-8859-51b7dbbf085b",
								true,
							},
							
							{
								"893eba12-1fc5-c9a5-b4a2-99eceb00f94f",
								true,
							},
							
							{
								"83a3840a-6faf-b23a-9db6-47150dc40784",
								true,
							},
							
							{
								"3b60d2e1-e515-0ba8-9411-20dee4e3be94",
								true,
							},
							
							{
								"e6ffb4a8-b4df-ee9c-8963-c35c9f09938a",
								true,
							},
						},
						displayPath = "Sildihn criterion/Zeless Gah",
						name = "Feint - Show of Strength",
						targetType = "Event Entity",
						uuid = "ba10d723-b381-d99e-9001-43d6e8f52f24",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "abac0383-9a77-4eff-9213-c41c77e4a7de",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Zeless Gah",
						uuid = "3e613a13-28e1-11f9-a44e-80034c7a922c",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Zeless Gah",
						uuid = "893eba12-1fc5-c9a5-b4a2-99eceb00f94f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Zeless Gah",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 29871,
						name = "Show of Strength",
						spellIDList = 
						{
							29871,
							30405,
						},
						uuid = "83a3840a-6faf-b23a-9db6-47150dc40784",
						version = 3,
					},
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "06fd45bd-5fb1-a2ee-81a0-c546c6778586",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "0e0c5804-b87f-e931-90fa-aa94fcac39c9",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 20 or job == 22 or job == 30 or job == 34 or job == 39 or job == 41",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Melee jobs",
						uuid = "3b60d2e1-e515-0ba8-9411-20dee4e3be94",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local duration = tonumber(eventArgs.channelTimeMax)\nif duration == nil or duration <= 0 then\n    return true\nend\n-- Time left comes from the caster's own cast bar.\nlocal caster = TensorCore.mGetEntity(eventArgs.entityID)\nlocal cast = caster and caster.castinginfo\nif not cast or cast.channelingid ~= eventArgs.spellID then return false end\nreturn duration - cast.channeltime <= 1.25",
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Near cast end",
						uuid = "e6ffb4a8-b4df-ee9c-8963-c35c9f09938a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "f557a14b-70ef-0a15-8859-51b7dbbf085b",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
			eventType = 3,
			name = "[Mit] Zeless Show of Strength - Feint",
			uuid = "8c5ee35f-6abc-cbea-b053-7ca544539a95",
			version = 2,
		},
		inheritedIndex = 140,
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "d1f4b747-a5bf-730f-80d5-c655597af5e3",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Zeless Gah",
						uuid = "82f64bf1-a84c-65cf-90ca-a11062be0265",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7549,
						conditions = 
						{
							
							{
								"cb453673-ff2d-8cdd-bb8a-5ef40d9e1e51",
								true,
							},
							
							{
								"1d9955c9-acf7-dd2d-9ea5-deae9a9efed5",
								true,
							},
							
							{
								"7ba22cef-e946-4a12-a314-cfcb79958bbe",
								true,
							},
							
							{
								"0cfe2503-2e9e-27b7-882b-93e6c21afaad",
								true,
							},
							
							{
								"be3c559d-56ed-9290-99b6-1be8a121479f",
								true,
							},
						},
						displayPath = "Sildihn criterion/Zeless Gah",
						name = "Feint - Firesteel Strike",
						targetType = "Event Entity",
						uuid = "6fbfecb4-f9e5-e243-8162-aac555e278a4",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "1f7edf1c-68ee-7f93-8462-cb42204ec838",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Zeless Gah",
						uuid = "9ffb6d3e-2928-9c94-b60a-b05d10c4c2f3",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Zeless Gah",
						uuid = "1d9955c9-acf7-dd2d-9ea5-deae9a9efed5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Zeless Gah",
						eventArgType = 2,
						eventSpellID = 29872,
						name = "Firesteel Strike",
						uuid = "7ba22cef-e946-4a12-a314-cfcb79958bbe",
						version = 3,
					},
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "5dadfbae-af7e-d214-af04-decf84a8911e",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "d95aeb7b-c618-d1c9-b05a-e49b6187d35d",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 20 or job == 22 or job == 30 or job == 34 or job == 39 or job == 41",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Melee jobs",
						uuid = "0cfe2503-2e9e-27b7-882b-93e6c21afaad",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local duration = tonumber(eventArgs.channelTimeMax)\nif duration == nil or duration <= 0 then\n    return true\nend\n-- Time left comes from the caster's own cast bar.\nlocal caster = TensorCore.mGetEntity(eventArgs.entityID)\nlocal cast = caster and caster.castinginfo\nif not cast or cast.channelingid ~= eventArgs.spellID then return false end\nreturn duration - cast.channeltime <= 1.25",
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Near cast end",
						uuid = "be3c559d-56ed-9290-99b6-1be8a121479f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "cb453673-ff2d-8cdd-bb8a-5ef40d9e1e51",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
			eventType = 3,
			name = "[Mit] Zeless Firesteel Strike - Feint",
			uuid = "5566fb59-a603-306e-b7fc-420eaf0250ce",
			version = 2,
		},
		inheritedIndex = 141,
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "1e167133-d52a-9262-abce-76bcc38435ab",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "1ccf3537-d395-dacf-b4fe-cc737c3e29a3",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "a3cc4166-ce22-bad3-b5b2-b06ba4a5abb3",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 3540,
						conditions = 
						{
							
							{
								"085b4c89-f2fe-e7c8-8de9-a2e846d4dc87",
								true,
							},
							
							{
								"39698d88-199c-2aed-9520-a5de155f047c",
								true,
							},
							
							{
								"b22f8417-e694-09c9-bbd8-ce23d0e6da1e",
								true,
							},
							
							{
								"49e1481f-9e18-addf-9f31-f68b7ea06c46",
								true,
							},
							
							{
								"4ae95513-9a25-13ff-b692-79617dc36eba",
								true,
							},
							
							{
								"07ddad09-1c3f-c41f-affe-4cc606174e5d",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Divine Veil",
						uuid = "6f6f0bff-9a77-e47d-b21c-54d33da82287",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "4323119b-1f0f-c74d-8833-cceb089d712a",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "2ddd5aad-213f-e0da-87a7-6e702407ecf3",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "137a0435-32f2-04da-bdbe-798479cbc4ef",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Zeless Gah",
						uuid = "39698d88-199c-2aed-9520-a5de155f047c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 29871,
						name = "Show of Strength",
						spellIDList = 
						{
							29871,
							30405,
						},
						uuid = "b22f8417-e694-09c9-bbd8-ce23d0e6da1e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						jobIDList = 
						{
							19,
						},
						name = "Paladin",
						uuid = "49e1481f-9e18-addf-9f31-f68b7ea06c46",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 3540,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Divine Veil ready",
						uuid = "4ae95513-9a25-13ff-b692-79617dc36eba",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 333",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Before enrage",
						uuid = "07ddad09-1c3f-c41f-affe-4cc606174e5d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "085b4c89-f2fe-e7c8-8de9-a2e846d4dc87",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
			eventType = 3,
			name = "[Mit] Zeless Show of Strength - Divine Veil",
			uuid = "ebb84078-2d3e-fd15-9191-b507f4bf1f5c",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "ccd90f01-0dc6-0f3c-a650-f3bcd856d557",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "c3d71c10-65f8-e8d2-b0ba-b634389fd42e",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "f5115280-683c-821f-bdd9-f35fa86631ca",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 16160,
						conditions = 
						{
							
							{
								"374b9406-42d1-d396-afcd-c1174824c199",
								true,
							},
							
							{
								"8ff1a6c9-f008-add6-9c0d-2ddd26eaecb1",
								true,
							},
							
							{
								"2c4ab0b1-81e8-53e4-ade7-03c4d4a12f97",
								true,
							},
							
							{
								"d5cb66d8-35eb-feaa-8358-35f633f20540",
								true,
							},
							
							{
								"182f0b2b-e31c-f6ea-8e70-2139f4b8015e",
								true,
							},
							
							{
								"b38b54f3-fd3f-fa6c-b030-e44e7c2d2bbe",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Heart of Light",
						uuid = "34c75874-8fa9-ac3d-bdc8-68b27dd6f2ad",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "a693f888-f1c8-b4f4-90d4-5501e37b382f",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "0df4c2d5-15cc-1be0-8579-7a885719a433",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "d68ad3b4-6fad-dee1-9ccf-6806f98d3e7f",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Zeless Gah",
						uuid = "8ff1a6c9-f008-add6-9c0d-2ddd26eaecb1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 29871,
						name = "Show of Strength",
						spellIDList = 
						{
							29871,
							30405,
						},
						uuid = "2c4ab0b1-81e8-53e4-ade7-03c4d4a12f97",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						jobIDList = 
						{
							37,
						},
						name = "Gunbreaker",
						uuid = "d5cb66d8-35eb-feaa-8358-35f633f20540",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16160,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Heart of Light ready",
						uuid = "182f0b2b-e31c-f6ea-8e70-2139f4b8015e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 333",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Before enrage",
						uuid = "b38b54f3-fd3f-fa6c-b030-e44e7c2d2bbe",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "374b9406-42d1-d396-afcd-c1174824c199",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
			eventType = 3,
			name = "[Mit] Zeless Show of Strength - Heart of Light",
			uuid = "c483c8e6-9641-a7b3-81f9-96126f08b49b",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "1df0a850-1699-4789-b83f-634e67f41f84",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "ab484c7d-9af0-c308-99b8-42fe67814397",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "e715a3af-37ab-b8d2-a2e3-d51d2179901c",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 16471,
						conditions = 
						{
							
							{
								"1bcd6a25-04f3-ebe2-a55c-a28896f786d7",
								true,
							},
							
							{
								"dbe44c4f-6e7a-1e3a-a1a4-2d95ae3c8212",
								true,
							},
							
							{
								"c3489641-28ea-3a91-9576-386a6b6307f6",
								true,
							},
							
							{
								"b792069a-d65e-f32e-b650-0612d2c839b0",
								true,
							},
							
							{
								"e9f940d8-9081-b38d-a2d2-d40133318ea2",
								true,
							},
							
							{
								"36a4df63-e76a-4be4-8a14-db9ef3436c26",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Dark Missionary",
						uuid = "10756843-91b9-c8fd-9f98-452dca2607fe",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "f65ca2fe-45ec-a628-864e-3011d43d5470",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "0d208ece-812b-ce17-9715-3ad799538a6a",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "345d0af4-4c60-5043-86b6-25b63b62f114",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Zeless Gah",
						uuid = "dbe44c4f-6e7a-1e3a-a1a4-2d95ae3c8212",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 29871,
						name = "Show of Strength",
						spellIDList = 
						{
							29871,
							30405,
						},
						uuid = "c3489641-28ea-3a91-9576-386a6b6307f6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						jobIDList = 
						{
							32,
						},
						name = "Dark Knight",
						uuid = "b792069a-d65e-f32e-b650-0612d2c839b0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16471,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Dark Missionary ready",
						uuid = "e9f940d8-9081-b38d-a2d2-d40133318ea2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 333",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Before enrage",
						uuid = "36a4df63-e76a-4be4-8a14-db9ef3436c26",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "1bcd6a25-04f3-ebe2-a55c-a28896f786d7",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
			eventType = 3,
			name = "[Mit] Zeless Show of Strength - Dark Missionary",
			uuid = "56df4ca1-b5c0-af6e-ae72-e899818d3bc7",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "41ec2e80-8e52-9a47-b706-708410784cfc",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "8f624220-de00-a48d-a87b-aa4286a34952",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "89f3abdc-17b9-201a-855c-22383a1d8e88",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7388,
						conditions = 
						{
							
							{
								"b93f58e6-44da-2334-8263-3934d22c823b",
								true,
							},
							
							{
								"b16da9f2-8cb8-2f95-bc1b-112bd96c4db1",
								true,
							},
							
							{
								"83113ffc-8370-aeb1-b3a1-b5f0f1e731a5",
								true,
							},
							
							{
								"e7eda0d4-fecc-c3bd-aa7a-83da3b2c640d",
								true,
							},
							
							{
								"a7ec7d0a-1754-940a-bd47-e44a1ac36b26",
								true,
							},
							
							{
								"1bed7e0a-fa2c-017e-949c-4c56b97b0e2f",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Shake It Off",
						uuid = "8a15e299-42fc-b014-bf62-a68483943c67",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "76a442c0-4150-de2f-93b0-5c55c337660e",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "29b4e0aa-aebe-4937-93eb-841c19c266e2",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "537a57f9-1002-1838-8172-ab446457cd3e",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Zeless Gah",
						uuid = "b16da9f2-8cb8-2f95-bc1b-112bd96c4db1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 29871,
						name = "Show of Strength",
						spellIDList = 
						{
							29871,
							30405,
						},
						uuid = "83113ffc-8370-aeb1-b3a1-b5f0f1e731a5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						jobIDList = 
						{
							3,
						},
						name = "Warrior",
						uuid = "e7eda0d4-fecc-c3bd-aa7a-83da3b2c640d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7388,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Shake It Off ready",
						uuid = "a7ec7d0a-1754-940a-bd47-e44a1ac36b26",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 333",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Before enrage",
						uuid = "1bed7e0a-fa2c-017e-949c-4c56b97b0e2f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "b93f58e6-44da-2334-8263-3934d22c823b",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
			eventType = 3,
			name = "[Mit] Zeless Show of Strength - WAR Shake It Off",
			uuid = "b23b8d36-9557-b269-a1f4-cd6e8cee8195",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "56c13719-fbbb-93f5-8c3b-39d5cd136f44",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "339874fe-947f-c700-912b-4aecea62999d",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "a64d0450-a493-43f5-8e12-bd6cd37f6c20",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 44,
						conditions = 
						{
							
							{
								"1a1a1a8a-17b3-778f-82e9-85067d4598a7",
								true,
							},
							
							{
								"ed641335-d1b2-0d8c-9a52-8f601bd80197",
								true,
							},
							
							{
								"fabc4009-83b2-654e-9d6e-200561a4d809",
								true,
							},
							
							{
								"9c6c4333-a99f-ead3-b522-95ae333a6ed1",
								true,
							},
							
							{
								"3f101b52-0e60-9ff8-93e7-03eef0152e04",
								true,
							},
							
							{
								"412f9423-ca06-718c-b44c-534658e7f6d8",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Vengeance",
						uuid = "8d007f79-011d-7b41-9743-6f84062d01cb",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "59452dc5-7d49-8f49-bc74-86348bb0c5fd",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "d6ab4c06-8e14-11e0-b569-5fb8c9973a2f",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "968a7eab-791c-0bdd-8a48-fb6fe24f7b69",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Zeless Gah",
						uuid = "ed641335-d1b2-0d8c-9a52-8f601bd80197",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgType = 2,
						eventSpellID = 29872,
						name = "Firesteel Strike",
						uuid = "fabc4009-83b2-654e-9d6e-200561a4d809",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						jobIDList = 
						{
							3,
						},
						name = "Warrior",
						uuid = "9c6c4333-a99f-ead3-b522-95ae333a6ed1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 44,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Vengeance ready",
						uuid = "3f101b52-0e60-9ff8-93e7-03eef0152e04",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 333",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Before enrage",
						uuid = "412f9423-ca06-718c-b44c-534658e7f6d8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "1a1a1a8a-17b3-778f-82e9-85067d4598a7",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
			eventType = 3,
			name = "[Mit] Zeless Firesteel Strike - WAR Vengeance",
			uuid = "ec815bdf-5628-85d4-9862-3698f2ff42f5",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "f93e7c13-1c53-1788-b995-07183a460fbf",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "2e4e18e0-c115-b4bc-a142-74b5633a64ef",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "008caee7-ffe0-6aad-a0a0-40181284c828",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7531,
						conditions = 
						{
							
							{
								"253ffa90-51fd-7cda-b88b-4efadb0094d9",
								true,
							},
							
							{
								"6664293e-8443-cd35-83c2-010e167b66b7",
								true,
							},
							
							{
								"fe91b0aa-babe-6207-a741-bbc3b95c168b",
								true,
							},
							
							{
								"ba8971be-287f-f46c-9275-8c93b6b3bd97",
								true,
							},
							
							{
								"2e0a29ca-991d-9661-81ed-1d1dc990d3f5",
								true,
							},
							
							{
								"1f18992b-5a33-3121-a06e-d3af7397edd2",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Rampart",
						uuid = "23fac3c3-54aa-8ebc-bdfc-e39eb7999c3b",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "c0289de1-10ce-6dfa-b77d-c1d7cff789e3",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "e7b4b568-c55e-a050-b736-a7d85639af5e",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "33043105-15f2-0990-8a12-4b80e893b864",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Zeless Gah",
						uuid = "6664293e-8443-cd35-83c2-010e167b66b7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Firesteel Fracture",
						spellIDList = 
						{
							29868,
							29869,
							30404,
						},
						uuid = "fe91b0aa-babe-6207-a741-bbc3b95c168b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						jobIDList = 
						{
							3,
						},
						name = "Warrior",
						uuid = "ba8971be-287f-f46c-9275-8c93b6b3bd97",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7531,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Rampart ready",
						uuid = "2e0a29ca-991d-9661-81ed-1d1dc990d3f5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 333",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Before enrage",
						uuid = "1f18992b-5a33-3121-a06e-d3af7397edd2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "253ffa90-51fd-7cda-b88b-4efadb0094d9",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
			eventType = 3,
			name = "[Mit] Zeless Firesteel Fracture - WAR Rampart",
			uuid = "b2902057-2272-1119-b25b-48bc8d491774",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "835cf56d-d652-8f3e-ba8a-127d13f9c598",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "39519bf0-e70a-c9ea-bcb9-750b02ae4e50",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "490d494f-d2c5-66ee-bce0-f401ad278e01",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7535,
						conditions = 
						{
							
							{
								"3e927ecd-0fa5-8b05-9f3d-c5e0487160ff",
								true,
							},
							
							{
								"c943339e-9a7d-1950-989f-7beadb8dad96",
								true,
							},
							
							{
								"1ff36fe5-06b0-e81a-b497-f599c4be38e9",
								true,
							},
							
							{
								"d72e07d0-a37f-fe83-a1e7-ef7240c7ce54",
								true,
							},
							
							{
								"5d319cf0-717d-7eb8-88a1-386ad6e055f1",
								true,
							},
							
							{
								"faa6460f-3de1-e557-be2c-6cb9c5a55b6a",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Reprisal",
						targetType = "Event Entity",
						uuid = "7d539e15-4518-bb4e-84c2-67e6b1d4793f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "9e4e81eb-7dc1-1676-8d55-09c98e1d29af",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "9c51a72a-70ea-f5d1-a661-56f82d2d32a9",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "66399a0b-9a39-cf30-85a0-c90652ccfe85",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Zeless Gah",
						uuid = "c943339e-9a7d-1950-989f-7beadb8dad96",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 29871,
						name = "Show of Strength",
						spellIDList = 
						{
							29871,
							30405,
						},
						uuid = "1ff36fe5-06b0-e81a-b497-f599c4be38e9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						jobIDList = 
						{
							1,
							3,
							32,
							37,
						},
						name = "Tanks",
						uuid = "d72e07d0-a37f-fe83-a1e7-ef7240c7ce54",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7535,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Reprisal ready",
						uuid = "5d319cf0-717d-7eb8-88a1-386ad6e055f1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 333",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Before enrage",
						uuid = "faa6460f-3de1-e557-be2c-6cb9c5a55b6a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "3e927ecd-0fa5-8b05-9f3d-c5e0487160ff",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
			eventType = 3,
			name = "[Mit] Zeless Show of Strength - Tank Reprisal",
			uuid = "7580051c-8139-3532-8139-985254251529",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "1923b53e-8800-c5da-8a6a-d77f8fba31a6",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "64168792-6e9e-b9c4-9b8a-e4b7aee55c91",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "4380601f-1038-c642-93ec-64927132f61f",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						aType = "ACR",
						conditions = 
						{
							
							{
								"6fd68e04-388e-7f79-8e3f-c65d07e9317b",
								true,
							},
							
							{
								"0c158e2f-7293-ee11-aa0e-fee3a27d7216",
								true,
							},
							
							{
								"4517202d-3f25-bb58-ad10-a55aaf589370",
								true,
							},
							
							{
								"16edc979-a1d0-47a8-843b-763be4af7104",
								true,
							},
							
							{
								"c851542e-55c7-03af-9f36-a4d227710aee",
								true,
							},
							
							{
								"36cfda06-0c26-23c9-a62c-86019156adb5",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						gVar = "ACR_RikuSCH3_Healbar_SacredSoil",
						name = "Sacred Soil",
						uuid = "f3148291-91f8-6b38-9e84-9ec1015a4204",
						variableTogglesType = 3,
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "8887d34f-6710-2abe-82d1-5f480c085be4",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "ebcb600b-96a7-a4d1-916f-40fa611adf69",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "198a8f8f-f12c-2d4a-b784-6d414440a83c",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Zeless Gah",
						uuid = "0c158e2f-7293-ee11-aa0e-fee3a27d7216",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 29871,
						name = "Show of Strength",
						spellIDList = 
						{
							29871,
							30405,
						},
						uuid = "4517202d-3f25-bb58-ad10-a55aaf589370",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 28",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						jobIDList = 
						{
							28,
						},
						name = "Scholar job",
						uuid = "16edc979-a1d0-47a8-843b-763be4af7104",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 188,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Sacred Soil ready",
						uuid = "c851542e-55c7-03af-9f36-a4d227710aee",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 30",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Opening Show window",
						uuid = "36cfda06-0c26-23c9-a62c-86019156adb5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "6fd68e04-388e-7f79-8e3f-c65d07e9317b",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
			eventType = 3,
			name = "[Mit] Zeless Show of Strength - SCH Sacred Soil",
			uuid = "2beb97d0-4bd8-a326-8700-24cb081a1863",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "c0d650f5-b629-afeb-be71-b6aace436c67",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "ea9c801d-8633-14b2-8575-86a0d36d7ba2",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "48b789fa-1d26-e123-9569-2e56ed4841c9",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 16538,
						conditions = 
						{
							
							{
								"59c4dd0b-db71-5a89-bf75-611f69ee7fe2",
								true,
							},
							
							{
								"18f7b607-e804-d2c0-b1c1-fbd7204cee7a",
								true,
							},
							
							{
								"ae60b0de-75e2-e529-b977-734126ee4499",
								true,
							},
							
							{
								"d7275613-6609-9f15-92e9-5b87120b1b1b",
								true,
							},
							
							{
								"893f452b-c996-4e63-aae1-b30326fab506",
								true,
							},
							
							{
								"b6d7cebf-d373-fc78-b38b-42e60b545b62",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Fey Illumination",
						uuid = "777e4f34-a6ae-27e9-affe-4e5eb28970a8",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "94f6b659-f56a-9cb1-9d68-0f294dbf897d",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "eeeb16b0-4257-e587-93ec-41edb78838d2",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "bf1cd5a3-7084-0065-bf02-790b0e8fdd0b",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Zeless Gah",
						uuid = "18f7b607-e804-d2c0-b1c1-fbd7204cee7a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 29871,
						name = "Show of Strength",
						spellIDList = 
						{
							29871,
							30405,
						},
						uuid = "ae60b0de-75e2-e529-b977-734126ee4499",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 28",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						jobIDList = 
						{
							28,
						},
						name = "Scholar job",
						uuid = "d7275613-6609-9f15-92e9-5b87120b1b1b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16538,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Fey Illumination ready",
						uuid = "893f452b-c996-4e63-aae1-b30326fab506",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 30",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Opening Show window",
						uuid = "b6d7cebf-d373-fc78-b38b-42e60b545b62",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "59c4dd0b-db71-5a89-bf75-611f69ee7fe2",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
			eventType = 3,
			name = "[Mit] Zeless Show of Strength - SCH Fey Illumination",
			uuid = "35ac4b95-5d76-7103-a803-3bde95b168ab",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "a2fd01ab-ba4f-696c-9495-6f8f0582d723",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "26343773-75b6-c127-ae09-1211da92ec47",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "9b976f61-81e5-aaae-b80e-b49128e1f811",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 16537,
						conditions = 
						{
							
							{
								"426f6327-8f55-ec77-8b41-62dc4b2c6858",
								true,
							},
							
							{
								"6f8bcd38-d724-bf4d-97ad-64a00373ca78",
								true,
							},
							
							{
								"f221aa49-e4e9-5bef-9bc7-29ac02471d19",
								true,
							},
							
							{
								"dc926325-de5c-49e1-a19b-dd40f6abbc0a",
								true,
							},
							
							{
								"e69aaa4b-3459-f9fa-a324-007ae39f1c4a",
								true,
							},
							
							{
								"c89a6212-c5d0-8ddc-ba6c-6f1d26e2ad6e",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Whispering Dawn",
						uuid = "3ba9fa13-b257-53c1-88b9-72b1ef1d3b71",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "b1a7b0a1-e289-d2b0-b702-f61d0ffb8b26",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "edfa9098-a939-0a2b-930f-776e3cb56ee5",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "44ab3122-2377-fb52-b5f8-d7262673def8",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Zeless Gah",
						uuid = "6f8bcd38-d724-bf4d-97ad-64a00373ca78",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 29871,
						name = "Show of Strength",
						spellIDList = 
						{
							29871,
							30405,
						},
						uuid = "f221aa49-e4e9-5bef-9bc7-29ac02471d19",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 28",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						jobIDList = 
						{
							28,
						},
						name = "Scholar job",
						uuid = "dc926325-de5c-49e1-a19b-dd40f6abbc0a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16537,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Whispering Dawn ready",
						uuid = "e69aaa4b-3459-f9fa-a324-007ae39f1c4a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer >= 100 and TensorReactions_CurrentCombatTimer < 328",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Later Show window",
						uuid = "c89a6212-c5d0-8ddc-ba6c-6f1d26e2ad6e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "426f6327-8f55-ec77-8b41-62dc4b2c6858",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
			eventType = 3,
			name = "[Mit/Heal] Zeless Show of Strength - SCH Whispering Dawn",
			uuid = "d7626363-2b44-b0d0-b950-51bdce37185d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "6267ae60-fac8-be09-9286-757ee67985f2",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "4ba654f4-74c7-525b-98a9-0f234abb168e",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "d186ca9e-a2b2-c046-880b-1c7b6e28ca12",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 16543,
						conditions = 
						{
							
							{
								"15d9940a-382b-df25-b36a-16c88518e451",
								true,
							},
							
							{
								"7470af21-810b-b47f-b89d-7877f0d16849",
								true,
							},
							
							{
								"58e6d6b3-f99a-0bc6-aa60-278aff5d5ab5",
								true,
							},
							
							{
								"5bd005b4-73ca-67d8-bc66-cad7e7780d7f",
								true,
							},
							
							{
								"baef3eac-f9a4-118b-83cc-078e0538e881",
								true,
							},
							
							{
								"0bacd01b-a34e-f5b8-ae0c-f895ab260b9d",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Fey Blessing",
						uuid = "95da1d03-df10-f3cb-99b4-388089a87c1d",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "e2d460f8-a658-ff12-9eb3-8bc691e09ef9",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "7dbc0c76-8663-9389-b0ee-c32e797b14e3",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "d5eb41c6-2d5a-1335-a223-d0a8ade221c9",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Zeless Gah",
						uuid = "7470af21-810b-b47f-b89d-7877f0d16849",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 29871,
						name = "Show of Strength",
						spellIDList = 
						{
							29871,
							30405,
						},
						uuid = "58e6d6b3-f99a-0bc6-aa60-278aff5d5ab5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 28",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						jobIDList = 
						{
							28,
						},
						name = "Scholar job",
						uuid = "5bd005b4-73ca-67d8-bc66-cad7e7780d7f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16543,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Fey Blessing ready",
						uuid = "baef3eac-f9a4-118b-83cc-078e0538e881",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer >= 100 and TensorReactions_CurrentCombatTimer < 328",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Later Show window",
						uuid = "0bacd01b-a34e-f5b8-ae0c-f895ab260b9d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "15d9940a-382b-df25-b36a-16c88518e451",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
			eventType = 3,
			name = "[Heal] Zeless Show of Strength - SCH Fey Blessing",
			uuid = "f486b08d-b1b4-3662-b54f-6b94df682c19",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "f01bbc86-2749-a633-ac47-820627f759f5",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "3a8a2334-4c22-c2a9-b48c-87bcd9f968e6",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "a0e51b01-8c22-c9e9-a560-0ffca2f1f2dc",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7437,
						conditions = 
						{
							
							{
								"09b66f50-f5a0-d24d-8807-c851f0ec28f3",
								true,
							},
							
							{
								"40f52c9c-2957-7fe9-8fea-4ce653eda36d",
								true,
							},
							
							{
								"932bfae7-a63d-1e3f-8410-41a3e05b5d80",
								true,
							},
							
							{
								"8736f3c9-bf75-314f-af5a-ac8373a28fa9",
								true,
							},
							
							{
								"9ea9a4f4-10e4-c80b-a73d-5e4b5d42d498",
								true,
							},
							
							{
								"96b3f2e4-37c9-9cc9-a5c3-36ff95dbdd3d",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Aetherpact",
						targetType = "Event Target",
						uuid = "368ed454-99b5-b822-835c-afde82d6a27a",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "b03948a3-fa30-55ad-96fd-dbbf8b252521",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "437f09f0-fa04-33ab-90fc-a63211f418b3",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "e01dc5ea-4446-49af-8d5e-ab06007a88c5",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Zeless Gah",
						uuid = "40f52c9c-2957-7fe9-8fea-4ce653eda36d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgType = 2,
						eventSpellID = 29872,
						name = "Firesteel Strike",
						uuid = "932bfae7-a63d-1e3f-8410-41a3e05b5d80",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 28",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						jobIDList = 
						{
							28,
						},
						name = "Scholar job",
						uuid = "8736f3c9-bf75-314f-af5a-ac8373a28fa9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7437,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Aetherpact ready",
						uuid = "9ea9a4f4-10e4-c80b-a73d-5e4b5d42d498",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 333",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Before enrage",
						uuid = "96b3f2e4-37c9-9cc9-a5c3-36ff95dbdd3d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "09b66f50-f5a0-d24d-8807-c851f0ec28f3",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
			eventType = 3,
			name = "[Mit/Utility] Zeless Firesteel Strike - SCH Aetherpact",
			uuid = "54057ded-acc7-c9ce-aeeb-2f3765615273",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "190cdc7e-259b-5842-a943-55f03bb3ab18",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "eb1a647e-7de8-0703-ae90-6e43c85d7734",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "8d9c7749-e09d-e915-bbfe-e39109358a33",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 16012,
						conditions = 
						{
							
							{
								"eb75554a-f503-b75b-9eb8-19ae64dfaac5",
								true,
							},
							
							{
								"2bbb1693-a33b-382f-bbbc-f8f93ebb44e0",
								true,
							},
							
							{
								"19a1eb89-7c8e-eb0e-a3b7-5ea43f84a440",
								true,
							},
							
							{
								"e06ef597-c3ee-8386-85ea-9603320c5f1a",
								true,
							},
							
							{
								"2c42a2bf-a4a2-db0f-96fe-09285fdcd14f",
								true,
							},
							
							{
								"defd963a-40cf-e656-b8f5-382ec69beef5",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Shield Samba",
						uuid = "61dea08e-d910-32c1-8088-d738ed25541f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "90938f08-eee0-3daa-9fea-aa43ef941211",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "fc8c9755-3ecb-e1d7-93eb-e616b9435045",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "c30cad43-27fe-e456-85de-22fee33ebd28",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Zeless Gah",
						uuid = "2bbb1693-a33b-382f-bbbc-f8f93ebb44e0",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 29871,
						name = "Show of Strength",
						spellIDList = 
						{
							29871,
							30405,
						},
						uuid = "19a1eb89-7c8e-eb0e-a3b7-5ea43f84a440",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 38",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						jobIDList = 
						{
							38,
						},
						name = "Dancer job",
						uuid = "e06ef597-c3ee-8386-85ea-9603320c5f1a",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16012,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Shield Samba ready",
						uuid = "2c42a2bf-a4a2-db0f-96fe-09285fdcd14f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 30",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Opening Show window",
						uuid = "defd963a-40cf-e656-b8f5-382ec69beef5",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "eb75554a-f503-b75b-9eb8-19ae64dfaac5",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
			eventType = 3,
			name = "[Mit] Zeless Show of Strength - DNC Shield Samba",
			uuid = "74c01503-b30a-574b-aa92-9bbc5568d0ea",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "1604094f-9a7f-4a80-8eec-c5a44d6ada47",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "d9c76c69-c5d9-b7b7-8118-53e64c52cff6",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "cea03a30-4eed-4b3c-a174-d067f2892036",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 16015,
						conditions = 
						{
							
							{
								"9aaefcc9-a4c2-4689-9a24-2309032ddf64",
								true,
							},
							
							{
								"bf47b0b8-a448-1acc-9643-13881b60d906",
								true,
							},
							
							{
								"7939cb08-78a1-edf2-91a1-41725b90c0d1",
								true,
							},
							
							{
								"bd481c05-e8fa-23ea-b368-6fad15d3a16e",
								true,
							},
							
							{
								"62737d8d-ec3d-34b8-94ac-20934263fb72",
								true,
							},
							
							{
								"becb6539-f1c7-7077-921c-96e76b5808b3",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Curing Waltz",
						uuid = "306846d7-a603-db62-9831-4f5c41e1fdf3",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "d566593c-47c1-0efd-96e1-8a3ecabd5cca",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "c6c1aa99-21f1-ad2e-b3bc-f2b7a4835b9a",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "584decb3-7b30-cfe7-b555-74b43f33d4f3",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Zeless Gah",
						uuid = "bf47b0b8-a448-1acc-9643-13881b60d906",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 29871,
						name = "Show of Strength",
						spellIDList = 
						{
							29871,
							30405,
						},
						uuid = "7939cb08-78a1-edf2-91a1-41725b90c0d1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 38",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						jobIDList = 
						{
							38,
						},
						name = "Dancer job",
						uuid = "bd481c05-e8fa-23ea-b368-6fad15d3a16e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16015,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Curing Waltz ready",
						uuid = "62737d8d-ec3d-34b8-94ac-20934263fb72",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer >= 100 and TensorReactions_CurrentCombatTimer < 328",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Later Show window",
						uuid = "becb6539-f1c7-7077-921c-96e76b5808b3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "9aaefcc9-a4c2-4689-9a24-2309032ddf64",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
			eventType = 3,
			name = "[Heal] Zeless Show of Strength - DNC Curing Waltz",
			uuid = "6b3915b4-e1b0-54cf-988e-8136f677445e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "9c2f33c3-6f14-078b-9388-516c2fe2cb19",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "940906a7-4eb4-8114-ac18-50972897009c",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "c70eb73f-d150-0b30-86a6-ef5e02363832",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7549,
						conditions = 
						{
							
							{
								"030264b3-13a2-4877-9043-e11c8ddfcdeb",
								true,
							},
							
							{
								"0520d847-a236-5953-844b-9d58482ed8c2",
								true,
							},
							
							{
								"1d8c1c53-e7ac-c86d-b5ee-6e90f3d3458c",
								true,
							},
							
							{
								"3b18d3a0-69ef-b71e-857b-302c8340ae56",
								true,
							},
							
							{
								"97335079-4410-6d53-8de3-bc5cb91dde78",
								true,
							},
							
							{
								"819e8d3f-508d-fb46-b6c8-e70812bfc9b1",
								true,
							},
							
							{
								"63c2c6fe-ce9a-98e1-b876-828ddac5e648",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Feint - Firesteel Fracture",
						targetType = "Event Entity",
						uuid = "a43533e0-0f2d-1f58-8d2e-b2bce0a1bae2",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "28e33801-d492-9401-99bf-f7a780214f4f",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "7de48219-957d-c703-a6ec-594fe6e48cb3",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "f74d6ddd-dca1-60dd-b287-ea4cee0d14e1",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Zeless Gah",
						uuid = "0520d847-a236-5953-844b-9d58482ed8c2",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Firesteel Fracture",
						spellIDList = 
						{
							29868,
							29869,
							30404,
						},
						uuid = "1d8c1c53-e7ac-c86d-b5ee-6e90f3d3458c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7549,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Feint ready",
						uuid = "63c2c6fe-ce9a-98e1-b876-828ddac5e648",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer < 333",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Before enrage",
						uuid = "97335079-4410-6d53-8de3-bc5cb91dde78",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 20 or job == 22 or job == 30 or job == 34 or job == 39 or job == 41",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Melee jobs",
						uuid = "3b18d3a0-69ef-b71e-857b-302c8340ae56",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local duration = tonumber(eventArgs.channelTimeMax)\nif duration == nil or duration <= 0 then\n    return true\nend\n-- Time left comes from the caster's own cast bar.\nlocal caster = TensorCore.mGetEntity(eventArgs.entityID)\nlocal cast = caster and caster.castinginfo\nif not cast or cast.channelingid ~= eventArgs.spellID then return false end\nreturn duration - cast.channeltime <= 1.25",
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Near cast end",
						uuid = "819e8d3f-508d-fb46-b6c8-e70812bfc9b1",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "030264b3-13a2-4877-9043-e11c8ddfcdeb",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
			eventType = 3,
			name = "[Mit] Zeless Firesteel Fracture - Melee Feint",
			uuid = "b7dcb932-4db2-5f55-8bcb-88ddaa430f0f",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "8188bd4b-85d2-7638-bdb8-2e0a9e2e6304",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "ae369284-e17e-a12e-972b-f9b0df65a648",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "05f24a27-f1a8-7aa4-9aec-501848280bd9",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 16012,
						conditions = 
						{
							
							{
								"8aa8252e-db64-349c-97bb-8163f914db8e",
								true,
							},
							
							{
								"2587f52d-3ccb-3d1e-acaa-900431d4032c",
								true,
							},
							
							{
								"4359ab83-ee05-0839-abda-d370a1d7bc75",
								true,
							},
							
							{
								"1c89a8a1-e906-5e0f-bd3d-94eeb904cece",
								true,
							},
							
							{
								"dc53d693-899a-1c55-b24c-19b1e9998d92",
								true,
							},
							
							{
								"9d58137e-89d5-fdb6-8098-a783a7783510",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Shield Samba 2",
						uuid = "6b4e2a25-d491-7fdf-bae2-485a9bf204de",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "1da7b918-ac31-5610-bf1f-aaaed4730588",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "763e110d-73a8-81ce-a224-2f6778fb6b75",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Zeless Gah",
						uuid = "9e4bff48-4117-11e6-8eb7-a1f829442c30",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Zeless Gah",
						uuid = "2587f52d-3ccb-3d1e-acaa-900431d4032c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 29871,
						name = "Show of Strength",
						spellIDList = 
						{
							29871,
							30405,
						},
						uuid = "4359ab83-ee05-0839-abda-d370a1d7bc75",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 38",
						conditionType = 14,
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						jobIDList = 
						{
							38,
						},
						name = "Dancer job",
						uuid = "1c89a8a1-e906-5e0f-bd3d-94eeb904cece",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 16012,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Shield Samba ready",
						uuid = "dc53d693-899a-1c55-b24c-19b1e9998d92",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "return TensorReactions_CurrentCombatTimer >= 220 and TensorReactions_CurrentCombatTimer < 328",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
						name = "Later Show window",
						uuid = "9d58137e-89d5-fdb6-8098-a783a7783510",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn criterion only",
						uuid = "8aa8252e-db64-349c-97bb-8163f914db8e",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Zeless Gah",
			eventType = 3,
			name = "[Mit] Zeless Show of Strength 2 - DNC Shield Samba",
			uuid = "b9da25b0-30fd-7b3d-815e-95df03f125ee",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Sildihn criterion/Mitigations",
			name = "Belladonna",
			uuid = "8a3d9e69-7664-e03e-b4c4-682c7896a86b",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "30812895-1af6-9444-bbd5-7ab46c431a51",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "3d1dc812-340c-9dc1-b654-008faab2926c",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Belladonna",
						uuid = "5600294f-853d-d34e-9a68-a98960049631",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						actionID = 7549,
						conditions = 
						{
							
							{
								"83a4bff2-4cb2-1ee5-a36c-c28df17f5db9",
								true,
							},
							
							{
								"9b1fdd6d-8e6e-1947-860b-367e52131b01",
								true,
							},
							
							{
								"ac074e08-76a9-28bb-a6ef-da7a1d116509",
								true,
							},
							
							{
								"d922959e-fbed-6eae-91c5-f9191d11f6c8",
								true,
							},
							
							{
								"ce6a4cd0-f2db-0951-add2-aa056ae4ea62",
								true,
							},
							
							{
								"e4853c38-b1e8-94c1-b22e-c27446388b52",
								true,
							},
							
							{
								"ece32f8e-ce46-9a1e-ab98-16f2060637ad",
								true,
							},
						},
						displayPath = "Sildihn criterion/Mitigations/Belladonna",
						name = "Feint - Deracinator",
						targetType = "Event Entity",
						uuid = "0ddae634-86b3-fa7a-b5d1-bebd50fb2ca3",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						displayPath = "",
						name = "Sildihn criterion",
						uuid = "77b6262d-f74b-a05a-83a4-99412bb48ffd",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion",
						name = "Mitigations",
						uuid = "781407d1-75fa-b595-a02f-14d2b49e8cf2",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						displayPath = "Sildihn criterion/Mitigations",
						name = "Belladonna",
						uuid = "b49e8e9f-f297-616c-9f75-1f8998eeed5d",
					},
					objectType = "folder",
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Belladonna",
						eventArgOptionType = 2,
						eventEntityContentID = 11514,
						name = "Belladonna",
						uuid = "9b1fdd6d-8e6e-1947-860b-367e52131b01",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						displayPath = "Sildihn criterion/Mitigations/Belladonna",
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 31072,
						name = "Deracinator casts",
						spellIDList = 
						{
							31074,
							31098,
						},
						uuid = "ac074e08-76a9-28bb-a6ef-da7a1d116509",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local player = TensorCore.mGetPlayer()\nif player == nil then\n    return false\nend\nlocal job = tonumber(player.job)\nreturn job == 20 or job == 22 or job == 30 or job == 34 or job == 39 or job == 41",
						dequeueIfLuaFalse = true,
						displayPath = "Sildihn criterion/Mitigations/Belladonna",
						name = "Melee jobs",
						uuid = "d922959e-fbed-6eae-91c5-f9191d11f6c8",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e or e.castinginfo.channelingid~=eventArgs.spellID then return false end\nlocal remain=e.castinginfo.casttime-e.castinginfo.channeltime\nreturn remain>0 and remain<=1.75",
						displayPath = "Sildihn criterion/Mitigations/Belladonna",
						name = "Near cast end",
						uuid = "ce6a4cd0-f2db-0951-add2-aa056ae4ea62",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 7549,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						displayPath = "Sildihn criterion/Mitigations/Belladonna",
						name = "Feint ready",
						uuid = "e4853c38-b1e8-94c1-b22e-c27446388b52",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn maps",
						uuid = "83a4bff2-4cb2-1ee5-a36c-c28df17f5db9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=TensorCore.mGetEntity(eventArgs.entityID)\nif not e then return false end\nlocal b=TensorCore.getBuff(e,1195)\nreturn not b or b.duration<e.castinginfo.casttime-e.castinginfo.channeltime+.3",
						name = "Feint needed",
						uuid = "ece32f8e-ce46-9a1e-ab98-16f2060637ad",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Mitigations/Belladonna",
			eventType = 3,
			name = "[Mit] Belladonna Deracinator - Melee Feint",
			uuid = "a2322adb-ff1d-4c29-8cab-7b3449343795",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "Sildihn criterion",
			name = "Utility",
			uuid = "4fd20aaa-477f-e5bd-b00d-f822ee344a8a",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						actionID = 29734,
						conditions = 
						{
							
							{
								"89853ba1-41a0-44c4-8986-12e09e335f49",
								true,
							},
							
							{
								"423e5d53-f352-61c6-ae1a-4337e30dca3b",
								true,
							},
							
							{
								"f0a95a4d-db98-f819-9df5-136f510cb0d2",
								true,
							},
						},
						ignoreWeaveRules = true,
						targetType = "Detection Target",
						uuid = "359cd176-4c36-4577-96e5-f8303410fc86",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
						},
						name = "Normal Criterion only",
						uuid = "89853ba1-41a0-44c4-8986-12e09e335f49",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=TensorCore.mGetEntity(eventArgs.detectionTargetID or 0)\nlocal p=TensorCore.mGetPlayer()\nif not e or not p or e.id==p.id then return false end\n_G.JacobSildihnRaiseWait=_G.JacobSildihnRaiseWait or {}\nlocal records=_G.JacobSildihnRaiseWait\nif e.hp.current>0 then records[e.id]=nil;return false end\nlocal now=GUI:GetTime()\nlocal w=records[e.id]\nif not w or now-w.last>2 then w={since=now};records[e.id]=w end\nw.last=now\nreturn now-w.since>=4",
						name = "Dead for four seconds",
						uuid = "18e0f8ee-7583-bcd8-93b5-f5344eabe508",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Party",
						comparator = 2,
						conditionType = 2,
						hpType = 2,
						partyTargetType = "Detection Target",
						uuid = "3a019a7f-9744-8c18-8f6a-9c0cf0e0c519",
						version = 3,
					},
				},
				
				{
					data = 
					{
						buffCheckType = 2,
						buffID = 148,
						category = "Party",
						partyTargetType = "Detection Target",
						uuid = "9cafe54a-47b4-ec04-8035-5297edf02565",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Filter",
						conditions = 
						{
							
							{
								"18e0f8ee-7583-bcd8-93b5-f5344eabe508",
								true,
							},
							
							{
								"3a019a7f-9744-8c18-8f6a-9c0cf0e0c519",
								true,
							},
							
							{
								"9cafe54a-47b4-ec04-8035-5297edf02565",
								true,
							},
						},
						filterIncludeDead = true,
						filterTargetType = "Party",
						name = "Unraised dead party member",
						uuid = "423e5d53-f352-61c6-ae1a-4337e30dca3b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						actionCDValue = 1,
						actionID = 29734,
						category = "Self",
						comparator = 2,
						conditionType = 4,
						uuid = "f0a95a4d-db98-f819-9df5-136f510cb0d2",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Utility",
			name = "[Utility] Sildihn - Variant Raise II after four seconds",
			throttleTime = 250,
			timeout = 0.5,
			uuid = "77247ea6-296e-af14-846d-8a45f33d44d0",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local blacklist=MoogleTelegraphs.Settings.aoeIDUserBlacklist\nlocal wanted={[29871]=\"Show of Strength\",[29854]=\"Cast Shadow\",[29852]=\"Cast Shadow\",[30306]=\"Ring of Might\",[30655]=\"Ring of Might\",[30298]=\"Rush of Might\",[30300]=\"Rush of Might\",[31066]=\"Uproot\",[30550]=\"Squeaky Clean\",[30305]=\"Ring of Might\",[30302]=\"Ring of Might\",[31078]=\"Blighted Gloom\",[31084]=\"Hells' Nebula\",[31082]=\"Dominion Slash\",[30574]=\"Brim Over\",[30557]=\"Fizzling Duster\",[30549]=\"Squeaky Clean\",[30568]=\"Chilling Duster\",[30569]=\"Bracing Duster\",[30570]=\"Fizzling Duster\",[30548]=\"Squeaky Clean\",[30547]=\"Squeaky Clean\",[31063]=\"Arboreal Storm\",[31068]=\"Honeyed Right\",[31069]=\"Honeyed Front\",[31077]=\"Creeping Ivy\",[31076]=\"Left Sweep\",[29869]=\"Firesteel Fracture\",[30296]=\"Rush of Might\",[30299]=\"Rush of Might\",[30303]=\"Ring of Might\",[30319]=\"Golden Flame\",[30320]=\"Silver Flame\",[30321]=\"Flash of Steel\",[30348]=\"Nothing Beside Remains\",[30308]=\"Rack and Ruin\",[30312]=\"Sundered Remains\",[31105]=\"Infernal Pain\",[31102]=\"Blighted Gloom\",[30585]=\"Squeaky Clean\",[31091]=\"Honeyed Left\",[30582]=\"Squeaky Clean\",[30583]=\"Squeaky Clean\",[30584]=\"Squeaky Clean\",[30592]=\"Fizzling Duster\",[30603]=\"Chilling Duster\",[30604]=\"Bracing Duster\",[30605]=\"Fizzling Duster\",[30609]=\"Brim Over\",[31088]=\"Acorn Bomb\",[31089]=\"Gelid Gale\",[31090]=\"Uproot\",[31095]=\"Bloody Caress\",[31096]=\"Atropine Spore\",[31097]=\"Frond Affront\",[31099]=\"Right Sweep\",[31100]=\"Left Sweep\",[31101]=\"Creeping Ivy\"}\nfor id,label in pairs(wanted) do\n blacklist[id]={label=label,source=\"Sil'dihn Reactions\"}\nend\nself.used=true",
						conditions = 
						{
							
							{
								"76a29311-40d5-03f1-b383-88c93bd45cc9",
								true,
							},
							
							{
								"ebe4127d-c3b3-9303-9222-e62be9a945c6",
								true,
							},
						},
						name = "Apply Sildihn blacklist",
						uuid = "c12de869-d26e-c2bd-915a-94962d48a9b5",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sildihn maps",
						uuid = "76a29311-40d5-03f1-b383-88c93bd45cc9",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "if not MoogleTelegraphs or not MoogleTelegraphs.Settings or not MoogleTelegraphs.Settings.aoeIDUserBlacklist then return false end\nlocal wanted={[29871]=\"Show of Strength\",[29854]=\"Cast Shadow\",[29852]=\"Cast Shadow\",[30306]=\"Ring of Might\",[30655]=\"Ring of Might\",[30298]=\"Rush of Might\",[30300]=\"Rush of Might\",[31066]=\"Uproot\",[30550]=\"Squeaky Clean\",[30305]=\"Ring of Might\",[30302]=\"Ring of Might\",[31078]=\"Blighted Gloom\",[31084]=\"Hells' Nebula\",[31082]=\"Dominion Slash\",[30574]=\"Brim Over\",[30557]=\"Fizzling Duster\",[30549]=\"Squeaky Clean\",[30568]=\"Chilling Duster\",[30569]=\"Bracing Duster\",[30570]=\"Fizzling Duster\",[30548]=\"Squeaky Clean\",[30547]=\"Squeaky Clean\",[31063]=\"Arboreal Storm\",[31068]=\"Honeyed Right\",[31069]=\"Honeyed Front\",[31077]=\"Creeping Ivy\",[31076]=\"Left Sweep\",[29869]=\"Firesteel Fracture\",[30296]=\"Rush of Might\",[30299]=\"Rush of Might\",[30303]=\"Ring of Might\",[30319]=\"Golden Flame\",[30320]=\"Silver Flame\",[30321]=\"Flash of Steel\",[30348]=\"Nothing Beside Remains\",[30308]=\"Rack and Ruin\",[30312]=\"Sundered Remains\",[31105]=\"Infernal Pain\",[31102]=\"Blighted Gloom\",[30585]=\"Squeaky Clean\",[31091]=\"Honeyed Left\",[30582]=\"Squeaky Clean\",[30583]=\"Squeaky Clean\",[30584]=\"Squeaky Clean\",[30592]=\"Fizzling Duster\",[30603]=\"Chilling Duster\",[30604]=\"Bracing Duster\",[30605]=\"Fizzling Duster\",[30609]=\"Brim Over\",[31088]=\"Acorn Bomb\",[31089]=\"Gelid Gale\",[31090]=\"Uproot\",[31095]=\"Bloody Caress\",[31096]=\"Atropine Spore\",[31097]=\"Frond Affront\",[31099]=\"Right Sweep\",[31100]=\"Left Sweep\",[31101]=\"Creeping Ivy\"}\nfor id,label in pairs(wanted) do\n local e=MoogleTelegraphs.Settings.aoeIDUserBlacklist[id]\n if type(e)~='table' or e.label~=label or e.source~=\"Sil'dihn Reactions\" then return true end\nend\nreturn false",
						dequeueIfLuaFalse = true,
						name = "Blacklist needs update",
						uuid = "ebe4127d-c3b3-9303-9222-e62be9a945c6",
						version = 3,
					},
				},
			},
			displayPath = "Sildihn criterion/Utility",
			name = "[Utility] Sildihn - Moogle Telegraphs blacklist",
			throttleTime = 5000,
			timeout = 1,
			uuid = "e3143e79-6d16-e49e-b04a-2b6c87670e3e",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Trash",
			uuid = "1b62ea4a-15db-9353-86c5-43e231760544",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "AutoSim",
			uuid = "0ade631b-d420-5b84-b475-c075ad8f9aaf",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "AutoSim",
			name = "Silkie",
			uuid = "9d9e69f8-f2df-727c-9607-4a2e6d5a752e",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if not SildihnControlConfig or SildihnControlConfig.fileApiVersion~=1 then\n local C=SildihnControlConfig or {reserveLL=true,reserveCD=true,countdownTarget=true,diagnostics=true,silkieNormal=283,silkieSavage=288,gladiator=285}\n C.keys={\"reserveLL\",\"reserveCD\",\"countdownTarget\",\"diagnostics\",\"silkieNormal\",\"silkieSavage\",\"gladiator\"}\n C.path=GetLuaModsPath()..[[TensorReactions\\Settings\\Sildihn.AutoSim.lua]]\n if not SildihnControlConfig and FileExists(C.path) then\n  local saved=FileLoad(C.path)\n  if type(saved)==\"table\" then\n   for _,key in ipairs(C.keys) do\n    local v=saved[key]\n    if type(v)==type(C[key]) and (type(v)~=\"number\" or (v==v and v>-math.huge and v<math.huge)) then C[key]=v end\n   end\n  end\n end\n function C.save()\n  local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local values={}\n  for _,key in ipairs(C.keys) do values[key]=C[key] end\n  FileSave(C.path,values)\n  C.status=\"Saved. Changes apply next combat.\"\n end\n C.fileApiVersion=1\n C.save()\n SildihnControlConfig=C\nend\nlocal C=SildihnControlConfig\n-- Criterion/Savage. Normal movement retains public BLM samples; Savage Silkie uses two local death-free clears.\n-- Movement is sampled repositioning, not a claim that every player must move for the full interval.\n-- Shared public API: unsupported phase types are ignored by compatible AutoSim ACRs.\n-- No FFLogs requests or credentials are stored in this reaction.\nlocal A=TensorCore.API.TensorACR\n-- Shared per-pull state prevents countdown and opening cast from applying twice.\ndata.sildihnAutoSim=data.sildihnAutoSim or {}\nlocal all=data.sildihnAutoSim\nall[4231]=all[4231] or {next=1}\nlocal state=all[4231]\nif state.done then self.used=true;return end\nif not state.setup then\n local p=TensorCore.mGetPlayer()\n A.setAutoSimKillTime(p and p.localmapid==1076 and C.silkieSavage or C.silkieNormal)\n -- No confirmed forced full downtime: boss damage continues through these mechanics.\n A.clearAutoSimPhases(\"FullDowntime\")\n A.clearAutoSimPhases(\"CasterDowntime\")\n A.clearAutoSimPhases(\"GroundFieldMovement\")\n A.clearAutoSimUncertainty()\n A.setAutoSimUnexpectedMovementPct(0.05)\n A.addAutoSimUncertainty(0,2)\n state.setup=true\nend\nlocal movement={{32.0,33.5},{54.0,58.5},{61.5,63.0},{64.0,70.5},{88.0,92.5},{96.5,97.5},{114.0,117.5},{118.5,122.0},{123.5,124.5},{130.0,131.5},{174.5,175.5},{178.5,179.5},{188.5,189.5},{191.0,192.5},{206.0,212.5},{218.5,221.0},{222.5,224.0},{230.5,236.0}}\n-- Observed personal repositioning union, not universal forced movement.\nlocal p=TensorCore.mGetPlayer()\nif p and p.localmapid==1076 then movement={{53.5,56.75},{62.27,69.17},{93.65,94.71},{112.40,116.53},{118.33,120.53},{121.22,123.12},{136.54,138.85},{139.27,142.40},{155.07,156.21},{180.77,183.29},{203.22,211.13},{232.32,236.03},{256.38,261.93},{262.21,265.43},{276.48,277.51},{278.27,279.56}} end\nwhile state.next<=#movement do\n local w=movement[state.next]\n A.addAutoSimPhase(\"CasterDowntime\",w[1],w[2])\n state.next=state.next+1\nend\n-- User remains at the new position; do not forecast automatic ground-field re-entry.\nstate.done=true\nself.used=true\n",
						conditions = 
						{
							
							{
								"b389f67d-f13f-7a4b-9638-f394f3de2e13",
								true,
							},
							
							{
								"e2d7e1b6-f8a9-0590-bf07-98fc27b776e6",
								true,
							},
							
							{
								"9fd53896-4091-44b8-a763-26cc3c427154",
								true,
							},
							
							{
								"3684fc36-6334-8752-a52e-805fd1d436fa",
								true,
							},
						},
						name = "Apply boss schedule once",
						uuid = "d820e33f-0209-b247-90bb-b8879dabea9a",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						localmapid = 1075,
						name = "Criterion/Savage",
						uuid = "b389f67d-f13f-7a4b-9638-f394f3de2e13",
						version = 3,
					},
				},
				
				{
					data = 
					{
						conditionType = 2,
						contentid = 11369,
						name = "Silkie",
						uuid = "e2d7e1b6-f8a9-0590-bf07-98fc27b776e6",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local ok,t=pcall(TensorCore.API.TensorACR.getAutoSimTime)\nreturn ok and type(t)==\"number\" and t<=0 and t>=-120",
						name = "AutoSim countdown ready",
						uuid = "3684fc36-6334-8752-a52e-805fd1d436fa",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "9fd53896-4091-44b8-a763-26cc3c427154",
						version = 3,
					},
				},
			},
			displayPath = "AutoSim/Silkie",
			eventType = 16,
			name = "[AutoSim] Silkie",
			timeout = 30,
			uuid = "1e17c2da-89cc-863a-b3a9-d749c6ff0f16",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if not SildihnControlConfig or SildihnControlConfig.fileApiVersion~=1 then\n local C=SildihnControlConfig or {reserveLL=true,reserveCD=true,countdownTarget=true,diagnostics=true,silkieNormal=283,silkieSavage=288,gladiator=285}\n C.keys={\"reserveLL\",\"reserveCD\",\"countdownTarget\",\"diagnostics\",\"silkieNormal\",\"silkieSavage\",\"gladiator\"}\n C.path=GetLuaModsPath()..[[TensorReactions\\Settings\\Sildihn.AutoSim.lua]]\n if not SildihnControlConfig and FileExists(C.path) then\n  local saved=FileLoad(C.path)\n  if type(saved)==\"table\" then\n   for _,key in ipairs(C.keys) do\n    local v=saved[key]\n    if type(v)==type(C[key]) and (type(v)~=\"number\" or (v==v and v>-math.huge and v<math.huge)) then C[key]=v end\n   end\n  end\n end\n function C.save()\n  local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local values={}\n  for _,key in ipairs(C.keys) do values[key]=C[key] end\n  FileSave(C.path,values)\n  C.status=\"Saved. Changes apply next combat.\"\n end\n C.fileApiVersion=1\n C.save()\n SildihnControlConfig=C\nend\nlocal C=SildihnControlConfig\n-- Criterion/Savage. Normal movement retains public BLM samples; Savage Silkie uses two local death-free clears.\n-- Movement is sampled repositioning, not a claim that every player must move for the full interval.\n-- Shared public API: unsupported phase types are ignored by compatible AutoSim ACRs.\n-- No FFLogs requests or credentials are stored in this reaction.\nlocal A=TensorCore.API.TensorACR\n-- Shared per-pull state prevents countdown and opening cast from applying twice.\ndata.sildihnAutoSim=data.sildihnAutoSim or {}\nlocal all=data.sildihnAutoSim\nall[4231]=all[4231] or {next=1}\nlocal state=all[4231]\nif state.done then self.used=true;return end\nif not state.setup then\n local p=TensorCore.mGetPlayer()\n A.setAutoSimKillTime(p and p.localmapid==1076 and C.silkieSavage or C.silkieNormal)\n -- No confirmed forced full downtime: boss damage continues through these mechanics.\n A.clearAutoSimPhases(\"FullDowntime\")\n A.clearAutoSimPhases(\"CasterDowntime\")\n A.clearAutoSimPhases(\"GroundFieldMovement\")\n A.clearAutoSimUncertainty()\n A.setAutoSimUnexpectedMovementPct(0.05)\n A.addAutoSimUncertainty(0,2)\n state.setup=true\nend\nlocal movement={{32.0,33.5},{54.0,58.5},{61.5,63.0},{64.0,70.5},{88.0,92.5},{96.5,97.5},{114.0,117.5},{118.5,122.0},{123.5,124.5},{130.0,131.5},{174.5,175.5},{178.5,179.5},{188.5,189.5},{191.0,192.5},{206.0,212.5},{218.5,221.0},{222.5,224.0},{230.5,236.0}}\n-- Observed personal repositioning union, not universal forced movement.\nlocal p=TensorCore.mGetPlayer()\nif p and p.localmapid==1076 then movement={{53.5,56.75},{62.27,69.17},{93.65,94.71},{112.40,116.53},{118.33,120.53},{121.22,123.12},{136.54,138.85},{139.27,142.40},{155.07,156.21},{180.77,183.29},{203.22,211.13},{232.32,236.03},{256.38,261.93},{262.21,265.43},{276.48,277.51},{278.27,279.56}} end\nwhile state.next<=#movement do\n local w=movement[state.next]\n A.addAutoSimPhase(\"CasterDowntime\",w[1],w[2])\n state.next=state.next+1\nend\n-- User remains at the new position; do not forecast automatic ground-field re-entry.\nstate.done=true\nself.used=true\n",
						conditions = 
						{
							
							{
								"2978a5f8-5d2f-38d1-bd4f-de775835376d",
								true,
							},
							
							{
								"6a1ed787-7da8-eec5-83d3-a02c5f6a1939",
								true,
							},
							
							{
								"2464d68c-3130-1ae0-8eb3-81ac8a8dd26f",
								true,
							},
							
							{
								"1d646353-ca89-4311-af60-4023fd8cc59a",
								true,
							},
							
							{
								"01cfe524-dfeb-5634-89b3-b7eeefe8d437",
								true,
							},
							
							{
								"9a14863c-3e60-fad0-b504-f283493ea07d",
								true,
							},
						},
						name = "Apply boss schedule once",
						uuid = "897c091f-6032-7045-8c9b-63a203c9bebc",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						localmapid = 1075,
						name = "Criterion/Savage",
						uuid = "2978a5f8-5d2f-38d1-bd4f-de775835376d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30553,
						name = "Opening cast",
						spellIDList = 
						{
							30553,
							30588,
						},
						uuid = "6a1ed787-7da8-eec5-83d3-a02c5f6a1939",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 11369,
						name = "Main boss",
						uuid = "2464d68c-3130-1ae0-8eb3-81ac8a8dd26f",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local all=data.sildihnAutoSim\nreturn not (all and all[4231] and all[4231].done)",
						dequeueIfLuaFalse = true,
						name = "Not applied this pull",
						uuid = "01cfe524-dfeb-5634-89b3-b7eeefe8d437",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local ok,t=pcall(TensorCore.API.TensorACR.getAutoSimTime)\nreturn ok and type(t)==\"number\" and t>=0 and t<=30",
						name = "AutoSim opening ready",
						uuid = "9a14863c-3e60-fad0-b504-f283493ea07d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "1d646353-ca89-4311-af60-4023fd8cc59a",
						version = 3,
					},
				},
			},
			displayPath = "AutoSim/Silkie",
			eventType = 3,
			name = "[AutoSim fallback] Silkie",
			timeout = 10,
			uuid = "98ed28c0-18b1-9e46-96c1-ebd08243fca2",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "AutoSim",
			name = "Gladiator of Sil'dih",
			uuid = "0b5bb8a8-13e5-fecf-9ca8-ba037a87a8de",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if not SildihnControlConfig or SildihnControlConfig.fileApiVersion~=1 then\n local C=SildihnControlConfig or {reserveLL=true,reserveCD=true,countdownTarget=true,diagnostics=true,silkieNormal=283,silkieSavage=288,gladiator=285}\n C.keys={\"reserveLL\",\"reserveCD\",\"countdownTarget\",\"diagnostics\",\"silkieNormal\",\"silkieSavage\",\"gladiator\"}\n C.path=GetLuaModsPath()..[[TensorReactions\\Settings\\Sildihn.AutoSim.lua]]\n if not SildihnControlConfig and FileExists(C.path) then\n  local saved=FileLoad(C.path)\n  if type(saved)==\"table\" then\n   for _,key in ipairs(C.keys) do\n    local v=saved[key]\n    if type(v)==type(C[key]) and (type(v)~=\"number\" or (v==v and v>-math.huge and v<math.huge)) then C[key]=v end\n   end\n  end\n end\n function C.save()\n  local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local values={}\n  for _,key in ipairs(C.keys) do values[key]=C[key] end\n  FileSave(C.path,values)\n  C.status=\"Saved. Changes apply next combat.\"\n end\n C.fileApiVersion=1\n C.save()\n SildihnControlConfig=C\nend\nlocal C=SildihnControlConfig\n-- Criterion/Savage. Normal movement retains public BLM samples; Savage Silkie uses two local death-free clears.\n-- Movement is sampled repositioning, not a claim that every player must move for the full interval.\n-- Shared public API: unsupported phase types are ignored by compatible AutoSim ACRs.\n-- No FFLogs requests or credentials are stored in this reaction.\nlocal A=TensorCore.API.TensorACR\n-- Shared per-pull state prevents countdown and opening cast from applying twice.\ndata.sildihnAutoSim=data.sildihnAutoSim or {}\nlocal all=data.sildihnAutoSim\nall[4232]=all[4232] or {next=1}\nlocal state=all[4232]\nif state.done then self.used=true;return end\nif not state.setup then\n A.setAutoSimKillTime(C.gladiator)\n -- No confirmed forced full downtime: boss damage continues through these mechanics.\n A.clearAutoSimPhases(\"FullDowntime\")\n A.clearAutoSimPhases(\"CasterDowntime\")\n A.clearAutoSimPhases(\"GroundFieldMovement\")\n A.clearAutoSimUncertainty()\n A.setAutoSimUnexpectedMovementPct(0.05)\n A.addAutoSimUncertainty(0,2)\n state.setup=true\nend\nlocal movement={{32.0,36.5},{39.0,41.0},{51.0,54.5},{56.0,59.5},{105.5,109.0},{111.5,117.0},{134.5,136.0},{148.5,150.0},{152.0,155.5},{165.0,167.5},{177.5,179.5},{180.5,184.0},{186.5,188.5},{189.5,193.5},{196.0,197.0},{215.5,223.5},{228.5,230.0}}\nlocal player = TensorCore.mGetPlayer()\nif player and player.localmapid == 1076 then\n -- West fake melee: preposition for the first ring, then cross back in\n -- between the observed hits at 109.984 and 112.015.\n -- Hold west for the solo stack; no additional caster movement forecast.\n movement[6] = {110.0, 112.5}\n table.remove(movement, 5) -- Savage move-out is added on the actual Ring cast.\nend\nwhile state.next<=#movement do\n local w=movement[state.next]\n A.addAutoSimPhase(\"CasterDowntime\",w[1],w[2])\n state.next=state.next+1\nend\n-- User remains at the new position; do not forecast automatic ground-field re-entry.\nstate.done=true\nself.used=true\n",
						conditions = 
						{
							
							{
								"bc8313c5-dd22-b9d1-a7b0-30e39f87a243",
								true,
							},
							
							{
								"41298867-24fe-4d1f-a360-80dd3db7e005",
								true,
							},
							
							{
								"6a9771b3-6116-4088-ba11-b58c04ec9350",
								true,
							},
							
							{
								"fff05307-6ed9-06b0-89e5-ae587e27478d",
								true,
							},
						},
						name = "Apply boss schedule once",
						uuid = "60ce75f0-d7ec-cd85-a295-fdeaa242227e",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						localmapid = 1075,
						name = "Criterion/Savage",
						uuid = "bc8313c5-dd22-b9d1-a7b0-30e39f87a243",
						version = 3,
					},
				},
				
				{
					data = 
					{
						conditionType = 2,
						contentid = 11387,
						name = "Gladiator of Sil'dih",
						uuid = "41298867-24fe-4d1f-a360-80dd3db7e005",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local ok,t=pcall(TensorCore.API.TensorACR.getAutoSimTime)\nreturn ok and type(t)==\"number\" and t<=0 and t>=-120",
						name = "AutoSim countdown ready",
						uuid = "fff05307-6ed9-06b0-89e5-ae587e27478d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "6a9771b3-6116-4088-ba11-b58c04ec9350",
						version = 3,
					},
				},
			},
			displayPath = "AutoSim/Gladiator of Sil'dih",
			eventType = 16,
			name = "[AutoSim] Gladiator of Sil'dih",
			timeout = 30,
			uuid = "cf36192a-b81b-b53d-9db7-2441056b5cb7",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if not SildihnControlConfig or SildihnControlConfig.fileApiVersion~=1 then\n local C=SildihnControlConfig or {reserveLL=true,reserveCD=true,countdownTarget=true,diagnostics=true,silkieNormal=283,silkieSavage=288,gladiator=285}\n C.keys={\"reserveLL\",\"reserveCD\",\"countdownTarget\",\"diagnostics\",\"silkieNormal\",\"silkieSavage\",\"gladiator\"}\n C.path=GetLuaModsPath()..[[TensorReactions\\Settings\\Sildihn.AutoSim.lua]]\n if not SildihnControlConfig and FileExists(C.path) then\n  local saved=FileLoad(C.path)\n  if type(saved)==\"table\" then\n   for _,key in ipairs(C.keys) do\n    local v=saved[key]\n    if type(v)==type(C[key]) and (type(v)~=\"number\" or (v==v and v>-math.huge and v<math.huge)) then C[key]=v end\n   end\n  end\n end\n function C.save()\n  local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local values={}\n  for _,key in ipairs(C.keys) do values[key]=C[key] end\n  FileSave(C.path,values)\n  C.status=\"Saved. Changes apply next combat.\"\n end\n C.fileApiVersion=1\n C.save()\n SildihnControlConfig=C\nend\nlocal C=SildihnControlConfig\n-- Criterion/Savage. Normal movement retains public BLM samples; Savage Silkie uses two local death-free clears.\n-- Movement is sampled repositioning, not a claim that every player must move for the full interval.\n-- Shared public API: unsupported phase types are ignored by compatible AutoSim ACRs.\n-- No FFLogs requests or credentials are stored in this reaction.\nlocal A=TensorCore.API.TensorACR\n-- Shared per-pull state prevents countdown and opening cast from applying twice.\ndata.sildihnAutoSim=data.sildihnAutoSim or {}\nlocal all=data.sildihnAutoSim\nall[4232]=all[4232] or {next=1}\nlocal state=all[4232]\nif state.done then self.used=true;return end\nif not state.setup then\n A.setAutoSimKillTime(C.gladiator)\n -- No confirmed forced full downtime: boss damage continues through these mechanics.\n A.clearAutoSimPhases(\"FullDowntime\")\n A.clearAutoSimPhases(\"CasterDowntime\")\n A.clearAutoSimPhases(\"GroundFieldMovement\")\n A.clearAutoSimUncertainty()\n A.setAutoSimUnexpectedMovementPct(0.05)\n A.addAutoSimUncertainty(0,2)\n state.setup=true\nend\nlocal movement={{32.0,36.5},{39.0,41.0},{51.0,54.5},{56.0,59.5},{105.5,109.0},{111.5,117.0},{134.5,136.0},{148.5,150.0},{152.0,155.5},{165.0,167.5},{177.5,179.5},{180.5,184.0},{186.5,188.5},{189.5,193.5},{196.0,197.0},{215.5,223.5},{228.5,230.0}}\nlocal player = TensorCore.mGetPlayer()\nif player and player.localmapid == 1076 then\n -- West fake melee: preposition for the first ring, then cross back in\n -- between the observed hits at 109.984 and 112.015.\n -- Hold west for the solo stack; no additional caster movement forecast.\n movement[6] = {110.0, 112.5}\n table.remove(movement, 5) -- Savage move-out is added on the actual Ring cast.\nend\nwhile state.next<=#movement do\n local w=movement[state.next]\n A.addAutoSimPhase(\"CasterDowntime\",w[1],w[2])\n state.next=state.next+1\nend\n-- User remains at the new position; do not forecast automatic ground-field re-entry.\nstate.done=true\nself.used=true\n",
						conditions = 
						{
							
							{
								"ec694e1e-5a3f-925c-9970-c44f6d9454c3",
								true,
							},
							
							{
								"af2ab967-c420-4520-8f67-bca5845bc53c",
								true,
							},
							
							{
								"d6a7dbc9-3510-d5fd-ab42-4dfc00af76bd",
								true,
							},
							
							{
								"84b65c45-bc3e-43d5-bf33-585578aa6c06",
								true,
							},
							
							{
								"45f88baf-3a0a-68e9-957a-66f236be9696",
								true,
							},
							
							{
								"85d290f3-cbde-fc5d-bf8c-8fd8846137ef",
								true,
							},
						},
						name = "Apply boss schedule once",
						uuid = "335ba04f-debf-e706-aaec-5448345ca322",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						localmapid = 1075,
						name = "Criterion/Savage",
						uuid = "ec694e1e-5a3f-925c-9970-c44f6d9454c3",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						eventSpellID = 30321,
						name = "Opening cast",
						spellIDList = 
						{
							30321,
							30643,
						},
						uuid = "af2ab967-c420-4520-8f67-bca5845bc53c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 11387,
						name = "Main boss",
						uuid = "d6a7dbc9-3510-d5fd-ab42-4dfc00af76bd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local all=data.sildihnAutoSim\nreturn not (all and all[4232] and all[4232].done)",
						dequeueIfLuaFalse = true,
						name = "Not applied this pull",
						uuid = "45f88baf-3a0a-68e9-957a-66f236be9696",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local ok,t=pcall(TensorCore.API.TensorACR.getAutoSimTime)\nreturn ok and type(t)==\"number\" and t>=0 and t<=30",
						name = "AutoSim opening ready",
						uuid = "85d290f3-cbde-fc5d-bf8c-8fd8846137ef",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "84b65c45-bc3e-43d5-bf33-585578aa6c06",
						version = 3,
					},
				},
			},
			displayPath = "AutoSim/Gladiator of Sil'dih",
			eventType = 3,
			name = "[AutoSim fallback] Gladiator of Sil'dih",
			timeout = 10,
			uuid = "f0ed6d2c-960d-a3ea-a046-5c3b6bd1b018",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "AutoSim",
			name = "Shadowcaster Zeless Gah",
			uuid = "3084a168-613b-bcdd-a44c-854692efb781",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Criterion only (1075). Local-group kill estimate; movement retains three public BLM samples.\n-- Movement is sampled repositioning, not a claim that every player must move for the full interval.\n-- Shared public API: unsupported phase types are ignored by compatible AutoSim ACRs.\n-- No FFLogs requests or credentials are stored in this reaction.\nlocal A=TensorCore.API.TensorACR\n-- Shared per-pull state prevents countdown and opening cast from applying twice.\ndata.sildihnAutoSim=data.sildihnAutoSim or {}\nlocal all=data.sildihnAutoSim\nall[4233]=all[4233] or {next=1}\nlocal state=all[4233]\nif state.done then self.used=true;return end\nif not state.setup then\n A.setAutoSimKillTime(268)\n -- No confirmed forced full downtime: boss damage continues through these mechanics.\n A.clearAutoSimPhases(\"FullDowntime\")\n A.clearAutoSimPhases(\"CasterDowntime\")\n A.clearAutoSimPhases(\"GroundFieldMovement\")\n A.clearAutoSimUncertainty()\n A.setAutoSimUnexpectedMovementPct(0.05)\n A.addAutoSimUncertainty(0,2)\n state.setup=true\nend\nlocal movement={{38.0,39.0},{49.0,52.0},{97.0,102.0},{105.5,108.5},{111.0,114.0},{121.0,122.0},{130.5,131.5},{134.5,136.0},{142.5,143.5},{162.5,165.0},{171.0,184.0},{187.0,189.5},{209.5,212.0},{213.5,215.5},{227.5,232.5}}\nwhile state.next<=#movement do\n local w=movement[state.next]\n A.addAutoSimPhase(\"CasterDowntime\",w[1],w[2])\n state.next=state.next+1\nend\n-- Plan a safe Between the Lines return after these BLM-supported dodge windows.\n-- Forecast only: this does not request or force the movement ability.\nlocal returns={{134.5,136.0},{142.5,143.5}}\nstate.nextReturn=state.nextReturn or 1\nwhile state.nextReturn<=#returns do\n local w=returns[state.nextReturn]\n A.addAutoSimPhase(\"GroundFieldMovement\",w[1],w[2],2)\n state.nextReturn=state.nextReturn+1\nend\nstate.done=true\nself.used=true\n",
						conditions = 
						{
							
							{
								"89815bdd-6852-8ab1-bd26-8819e9af3f81",
								true,
							},
							
							{
								"b3ad16f0-cd7a-c488-9db7-91937508e3cd",
								true,
							},
							
							{
								"9faf651e-be3d-4dcb-9af9-cdddfdae327e",
								true,
							},
							
							{
								"08a61150-29be-87ef-afac-6b3818265c40",
								true,
							},
						},
						name = "Apply boss schedule once",
						uuid = "889e7afe-733c-484a-b3ed-89d7cb8418fe",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1075,
						name = "Criterion Sil'dihn (1075)",
						uuid = "89815bdd-6852-8ab1-bd26-8819e9af3f81",
						version = 3,
					},
				},
				
				{
					data = 
					{
						conditionType = 2,
						contentid = 11393,
						name = "Shadowcaster Zeless Gah",
						uuid = "b3ad16f0-cd7a-c488-9db7-91937508e3cd",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local ok,t=pcall(TensorCore.API.TensorACR.getAutoSimTime)\nreturn ok and type(t)==\"number\" and t<=0 and t>=-120",
						name = "AutoSim countdown ready",
						uuid = "08a61150-29be-87ef-afac-6b3818265c40",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "9faf651e-be3d-4dcb-9af9-cdddfdae327e",
						version = 3,
					},
				},
			},
			displayPath = "AutoSim/Shadowcaster Zeless Gah",
			eventType = 16,
			name = "[AutoSim] Shadowcaster Zeless Gah",
			timeout = 30,
			uuid = "e389dfac-216e-3748-b7ce-fb2c8af7cbdd",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "-- Criterion only (1075). Local-group kill estimate; movement retains three public BLM samples.\n-- Movement is sampled repositioning, not a claim that every player must move for the full interval.\n-- Shared public API: unsupported phase types are ignored by compatible AutoSim ACRs.\n-- No FFLogs requests or credentials are stored in this reaction.\nlocal A=TensorCore.API.TensorACR\n-- Shared per-pull state prevents countdown and opening cast from applying twice.\ndata.sildihnAutoSim=data.sildihnAutoSim or {}\nlocal all=data.sildihnAutoSim\nall[4233]=all[4233] or {next=1}\nlocal state=all[4233]\nif state.done then self.used=true;return end\nif not state.setup then\n A.setAutoSimKillTime(268)\n -- No confirmed forced full downtime: boss damage continues through these mechanics.\n A.clearAutoSimPhases(\"FullDowntime\")\n A.clearAutoSimPhases(\"CasterDowntime\")\n A.clearAutoSimPhases(\"GroundFieldMovement\")\n A.clearAutoSimUncertainty()\n A.setAutoSimUnexpectedMovementPct(0.05)\n A.addAutoSimUncertainty(0,2)\n state.setup=true\nend\nlocal movement={{38.0,39.0},{49.0,52.0},{97.0,102.0},{105.5,108.5},{111.0,114.0},{121.0,122.0},{130.5,131.5},{134.5,136.0},{142.5,143.5},{162.5,165.0},{171.0,184.0},{187.0,189.5},{209.5,212.0},{213.5,215.5},{227.5,232.5}}\nwhile state.next<=#movement do\n local w=movement[state.next]\n A.addAutoSimPhase(\"CasterDowntime\",w[1],w[2])\n state.next=state.next+1\nend\n-- Plan a safe Between the Lines return after these BLM-supported dodge windows.\n-- Forecast only: this does not request or force the movement ability.\nlocal returns={{134.5,136.0},{142.5,143.5}}\nstate.nextReturn=state.nextReturn or 1\nwhile state.nextReturn<=#returns do\n local w=returns[state.nextReturn]\n A.addAutoSimPhase(\"GroundFieldMovement\",w[1],w[2],2)\n state.nextReturn=state.nextReturn+1\nend\nstate.done=true\nself.used=true\n",
						conditions = 
						{
							
							{
								"caa2508b-c479-cdc7-b8de-4fba6eb50b93",
								true,
							},
							
							{
								"e9d99d6d-fdc0-d37d-b22f-7280136b6217",
								true,
							},
							
							{
								"14e269ea-5d6a-23d5-b60c-beb72b59dead",
								true,
							},
							
							{
								"adc0273b-0865-4247-b546-c4b5363eebc8",
								true,
							},
							
							{
								"05de6b9b-e210-de93-b953-041cad8fabd7",
								true,
							},
							
							{
								"5feae289-e633-29bf-abd5-a548bb448553",
								true,
							},
						},
						name = "Apply boss schedule once",
						uuid = "a26a0fc5-82b7-4010-b529-2c1df1e96b26",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1075,
						name = "Criterion only",
						uuid = "caa2508b-c479-cdc7-b8de-4fba6eb50b93",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgType = 2,
						eventSpellID = 29871,
						name = "Opening cast",
						uuid = "e9d99d6d-fdc0-d37d-b22f-7280136b6217",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 2,
						eventEntityContentID = 11393,
						name = "Main boss",
						uuid = "14e269ea-5d6a-23d5-b60c-beb72b59dead",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local all=data.sildihnAutoSim\nreturn not (all and all[4233] and all[4233].done)",
						dequeueIfLuaFalse = true,
						name = "Not applied this pull",
						uuid = "05de6b9b-e210-de93-b953-041cad8fabd7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local ok,t=pcall(TensorCore.API.TensorACR.getAutoSimTime)\nreturn ok and type(t)==\"number\" and t>=0 and t<=30",
						name = "AutoSim opening ready",
						uuid = "5feae289-e633-29bf-abd5-a548bb448553",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "adc0273b-0865-4247-b546-c4b5363eebc8",
						version = 3,
					},
				},
			},
			displayPath = "AutoSim/Shadowcaster Zeless Gah",
			eventType = 3,
			name = "[AutoSim fallback] Shadowcaster Zeless Gah",
			timeout = 10,
			uuid = "4899bfa3-e9b3-73a9-892e-7f2f59fb8b55",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "AutoSim",
			name = "Potion",
			uuid = "844e284c-20bb-2d5c-b49d-4b9489e3d426",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "ACR",
						conditions = 
						{
							
							{
								"307ad893-1b79-4b0b-8bd0-68dfd2816f6c",
								true,
							},
							
							{
								"b690e68c-23ed-4aef-a58a-5486cae79107",
								true,
							},
						},
						gVar = "ACR_TensorNuke4_Potion",
						uuid = "962b53b4-b64f-ae84-9b56-f8139dc1caee",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.sildihnPotionMode = \"boss\"\nself.used = true",
						conditions = 
						{
							
							{
								"307ad893-1b79-4b0b-8bd0-68dfd2816f6c",
								true,
							},
							
							{
								"b690e68c-23ed-4aef-a58a-5486cae79107",
								true,
							},
						},
						name = "Remember potion mode",
						uuid = "489cffa3-01c5-8ec1-bc0d-6fdd813c9bfc",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p = TensorCore.mGetPlayer()\nif not p then return false end\nlocal inDuty = p.localmapid == 1075 or p.localmapid == 1076\nif not inDuty or data.sildihnPotionMode == \"boss\" then return false end\nlocal target = TensorCore.mGetTarget()\nlocal boss = target and target.alive and target.attackable and\n    (target.contentid == 11369 or target.contentid == 11387 or target.contentid == 11393)\nif not boss and p.incombat then\n    for _, id in ipairs({11369,11387,11393}) do\n        for _, entity in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=id}) or {}) do\n            if entity.alive and entity.incombat then boss = true; break end\n        end\n        if boss then break end\n    end\nend\nreturn boss == true",
						dequeueIfLuaFalse = true,
						name = "Enable potion for bosses",
						uuid = "b690e68c-23ed-4aef-a58a-5486cae79107",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "307ad893-1b79-4b0b-8bd0-68dfd2816f6c",
						version = 3,
					},
				},
			},
			displayPath = "AutoSim/Potion",
			name = "[Potion] Enable potion for bosses",
			throttleTime = 250,
			uuid = "ca0b5309-0885-4e4c-9ff0-9b5e0fa7da00",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "ACR",
						conditions = 
						{
							
							{
								"19d6da8c-de39-4d01-ab7f-97d4c3f10b82",
								true,
							},
							
							{
								"fc90f9e4-8393-bb02-a3e3-465920bf708e",
								true,
							},
						},
						gVar = "ACR_TensorNuke4_Potion",
						gVarValue = 2,
						uuid = "febf7857-a8e1-a957-95f5-9a49128bfa04",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.sildihnPotionMode = \"trash\"\nself.used = true",
						conditions = 
						{
							
							{
								"19d6da8c-de39-4d01-ab7f-97d4c3f10b82",
								true,
							},
							
							{
								"fc90f9e4-8393-bb02-a3e3-465920bf708e",
								true,
							},
						},
						name = "Remember potion mode",
						uuid = "6953a12e-c639-ac5a-8057-bff22d2b2762",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p = TensorCore.mGetPlayer()\nif not p then return false end\nlocal inDuty = p.localmapid == 1075 or p.localmapid == 1076\nif not inDuty or data.sildihnPotionMode == \"trash\" then return false end\nlocal target = TensorCore.mGetTarget()\nlocal boss = target and target.alive and target.attackable and\n    (target.contentid == 11369 or target.contentid == 11387 or target.contentid == 11393)\nif not boss and p.incombat then\n    for _, id in ipairs({11369,11387,11393}) do\n        for _, entity in pairs(TensorCore.getEntityGroupList(\"ContentID\", {contentid=id}) or {}) do\n            if entity.alive and entity.incombat then boss = true; break end\n        end\n        if boss then break end\n    end\nend\nreturn not boss",
						dequeueIfLuaFalse = true,
						name = "Disable potion on trash",
						uuid = "fc90f9e4-8393-bb02-a3e3-465920bf708e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "19d6da8c-de39-4d01-ab7f-97d4c3f10b82",
						version = 3,
					},
				},
			},
			displayPath = "AutoSim/Potion",
			name = "[Potion] Disable potion on trash",
			throttleTime = 250,
			uuid = "642f70a9-0283-325b-b9a6-31e9ea3c209c",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "ACR",
						conditions = 
						{
							
							{
								"3efc55d7-6093-7556-b563-de31f59fe168",
								true,
							},
						},
						gVar = "ACR_TensorNuke4_Potion",
						uuid = "cd9a940d-12a9-9eb8-85d1-4f9714a1b1c0",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "data.sildihnPotionMode = nil\nself.used = true",
						conditions = 
						{
							
							{
								"3efc55d7-6093-7556-b563-de31f59fe168",
								true,
							},
						},
						name = "Remember potion mode",
						uuid = "10292ba5-01c9-274d-bb14-cfd995a80150",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p = TensorCore.mGetPlayer()\nif not p then return false end\nlocal inDuty = p.localmapid == 1075 or p.localmapid == 1076\nreturn not inDuty and data.sildihnPotionMode == \"trash\"",
						dequeueIfLuaFalse = true,
						name = "Restore potion when leaving duty",
						uuid = "3efc55d7-6093-7556-b563-de31f59fe168",
						version = 3,
					},
				},
			},
			displayPath = "AutoSim/Potion",
			name = "[Potion] Restore potion when leaving duty",
			throttleTime = 250,
			uuid = "ddd4ae56-d2ce-3eb6-bf92-65b0ca5d9ab3",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "General",
			uuid = "f813773b-8596-5e14-8a97-028b7b2994b9",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local function run()\nif AnyoneCore and AnyoneCore.Settings and AnyoneCore.Settings.PrepullHelper then\n    if AnyoneCore.Settings.PrepullHelper.enabled then\n        AnyoneCore.Settings.PrepullHelper.enabled = false\n    end\n    self.used = true\nend\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"3e4d77a1-da70-4ec3-a375-33c6bc55126a",
								true,
							},
						},
						name = "[AA] Disable Prepull Helper - Zone entry",
						uuid = "81692fca-6177-455e-a853-997f5200cca2",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local map=eventArgs.newMapID\nreturn map==1075 or map==1076",
						dequeueIfLuaFalse = true,
						name = "Entered Sil'dihn criterion",
						uuid = "3e4d77a1-da70-4ec3-a375-33c6bc55126a",
						version = 3,
					},
				},
			},
			displayPath = "General",
			eventType = 11,
			execute = "if AnyoneCore and AnyoneCore.Settings and AnyoneCore.Settings.PrepullHelper then\n    if AnyoneCore.Settings.PrepullHelper.enabled then\n        AnyoneCore.Settings.PrepullHelper.enabled = false\n    end\n    self.used = true\nend",
			name = "[AA] Disable Prepull Helper - Zone entry",
			throttleTime = 1000,
			uuid = "937e8d58-45f2-2469-9ec3-938527d548e1",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local function run()\nif AnyoneCore and AnyoneCore.Settings and AnyoneCore.Settings.PrepullHelper then\n    if AnyoneCore.Settings.PrepullHelper.enabled then\n        AnyoneCore.Settings.PrepullHelper.enabled = false\n    end\n    self.used = true\nend\nend\nrun()\nself.used=true",
						conditions = 
						{
							
							{
								"4a534ae1-abda-4946-a3ef-ed482abf4701",
								true,
							},
							
							{
								"b6ef6d65-7031-49a2-b8e4-3dccaa185291",
								true,
							},
						},
						name = "[AA] Disable Prepull Helper - Countdown",
						uuid = "cfe1a46b-09a5-4629-83f7-6cbeaab4fe10",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nlocal map=p and p.localmapid\nreturn map==1075 or map==1076",
						dequeueIfLuaFalse = true,
						name = "In Sil'dihn criterion",
						uuid = "b6ef6d65-7031-49a2-b8e4-3dccaa185291",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Maps 1075/1076",
						uuid = "4a534ae1-abda-4946-a3ef-ed482abf4701",
						version = 3,
					},
				},
			},
			displayPath = "General",
			eventType = 16,
			execute = "if AnyoneCore and AnyoneCore.Settings and AnyoneCore.Settings.PrepullHelper then\n    if AnyoneCore.Settings.PrepullHelper.enabled then\n        AnyoneCore.Settings.PrepullHelper.enabled = false\n    end\n    self.used = true\nend",
			name = "[AA] Disable Prepull Helper - Countdown",
			uuid = "03b72cd7-0b8a-6290-8d8a-1d9a8fd6efdd",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "AutoSim ",
			uuid = "26ae482c-6881-3296-98ae-e99f0cdcabbb",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "AutoSim ",
			name = " encounter settings",
			uuid = "f35e9d0c-8678-4c0d-b2bb-7c2d246dd675",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if not SildihnControlConfig or SildihnControlConfig.fileApiVersion~=1 then\n local C=SildihnControlConfig or {reserveLL=true,reserveCD=true,countdownTarget=true,diagnostics=true,silkieNormal=283,silkieSavage=288,gladiator=285}\n C.keys={\"reserveLL\",\"reserveCD\",\"countdownTarget\",\"diagnostics\",\"silkieNormal\",\"silkieSavage\",\"gladiator\"}\n C.path=GetLuaModsPath()..[[TensorReactions\\Settings\\Sildihn.AutoSim.lua]]\n if not SildihnControlConfig and FileExists(C.path) then\n  local saved=FileLoad(C.path)\n  if type(saved)==\"table\" then\n   for _,key in ipairs(C.keys) do\n    local v=saved[key]\n    if type(v)==type(C[key]) and (type(v)~=\"number\" or (v==v and v>-math.huge and v<math.huge)) then C[key]=v end\n   end\n  end\n end\n function C.save()\n  local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local values={}\n  for _,key in ipairs(C.keys) do values[key]=C[key] end\n  FileSave(C.path,values)\n  C.status=\"Saved. Changes apply next combat.\"\n end\n C.fileApiVersion=1\n C.save()\n SildihnControlConfig=C\nend\nlocal C=SildihnControlConfig\nlocal S=data.sildihnControl\nif not S then\n S={owned={},groups={},washCount=0};data.sildihnControl=S\n S.p1groups={[11514]=1,[11510]=2,[11511]=3,[11512]=3,[11513]=4,[11481]=4}\n S.p2ids={[11515]=true,[11506]=true}\n function S.log(message)\n  if not C.diagnostics then return end\n  local line=\"[Sildihn AutoSim] \"..message;d(line)\n end\n function S.restore()\n  for var,old in pairs(S.owned) do if _G[var]==false then _G[var]=old end;S.owned[var]=nil end\n  if S.held then S.log(\"final trash reserve released\");S.held=nil end\n end\n function S.wash(args)\n  local e=TensorCore.mGetEntity(args.entityID)\n  if not e or e.castinginfo.channelingid~=args.spellID then return end\n  if args.spellID==30557 or args.spellID==30592 then\n   local ok,t=pcall(TensorCore.API.TensorACR.getAutoSimTime)\n   if ok and type(t)==\"number\" and t>=0 and t<30 then return 0 end\n   return\n  end\n  local start=Now()-e.castinginfo.channeltime*1000\n  if S.washBoss~=e.id then S.washBoss=e.id;S.washCount=0;S.washStart=nil end\n  if not S.washStart or math.abs(start-S.washStart)>1000 then\n   S.washStart=start;S.washCount=S.washCount+1\n   S.log(\"Total Wash=\"..S.washCount..\" assigned=\"..((S.washCount==2 or S.washCount==4) and \"caster Addle window\" or \"no caster Addle\"))\n  end\n  return S.washCount\n end\n function S.tick()\n  local p=TensorCore.mGetPlayer();local target=TensorCore.mGetTarget()\n  if not p then S.restore();return end\n  if not target or not target.hp or target.hp.current<=0 or not target.attackable then\n   if not ((p.job==25 and C.reserveLL) or (p.job~=25 and C.reserveCD)) then S.restore() end\n   return\n  end\n  local stage=S.p1groups[target.contentid] and 1 or (S.p2ids[target.contentid] and 2 or 0)\n  if stage==0 then S.restore();return end\n  for k in pairs(S.groups) do S.groups[k]=nil end\n  local count=0\n  local enemies=TensorCore.getEntityGroupList(\"Enemy\")\n  for _,e in pairs(enemies) do\n   if e.targetable and e.attackable and e.hp and e.hp.current>0 then\n    if stage==1 then local g=S.p1groups[e.contentid];if g and not S.groups[g] then S.groups[g]=true;count=count+1 end\n    elseif S.p2ids[e.contentid] then count=count+1 end\n   end\n  end\n  local reserve = (stage==1 and count==1) or (stage==2 and count>=1 and count<=2)\n  if not reserve then S.restore();return end\n  local hold=(p.job==25 and C.reserveLL) or (p.job~=25 and C.reserveCD)\n  if not hold then S.restore();return end\nlocal function shouldHoldApex(player)\n if player.job ~= 23 or not player.incombat or not player.pos then return false end\n local count, healthy = 0, false\n TensorCore.forEachEntity(\"alive,targetable,attackable\", function(id)\n  local enemy = TensorCore.mGetEntity(id)\n  if enemy and enemy.incombat and enemy.pos then\n   local dx, dz = enemy.pos.x - player.pos.x, enemy.pos.z - player.pos.z\n   if dx * dx + dz * dz <= 30 * 30 and math.abs(enemy.pos.y - player.pos.y) <= 8 then\n    count = count + 1\n    if not enemy.hp or not enemy.hp.percent or enemy.hp.percent > 8 then healthy = true end\n   end\n  end\n end)\n return count >= 1 and count <= 2 and not healthy\nend\n\nlocal apex = \"ACR_TensorRequiem4_Apex\"\nif (true) and (_G[apex] == true or S.owned[apex]) and shouldHoldApex(p) then\n S.owned[apex] = true\n _G[apex] = false\nelseif S.owned[apex] then\n if _G[apex] == false then _G[apex] = true end\n S.owned[apex] = nil\nend\n\n  local suffix=p.job==25 and \"_LeyLines$\" or \"_CD$\"\n  for _,option in pairs(TensorCore.API.TensorACR.getQuickToggles() or {}) do\n   local var=option.var\n   if var and var:match(suffix) and type(_G[var])==\"boolean\" then\n    if _G[var] and S.owned[var]==nil then S.owned[var]=true end\n    if S.owned[var]~=nil then _G[var]=false end\n   end\n  end\n  if not S.held then S.held=true;S.log(\"reserve trash before boss \"..stage..\"; holding \"..(p.job==25 and \"new Ley Lines uses\" or \"offensive CD toggle\")) end\n end\nend\nif (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady()) then S.tick() else S.restore() end\nself.used=true\n",
						conditions = 
						{
							
							{
								"73cb3bfc-14dc-ea20-a6bb-933fbd0660c7",
								true,
							},
							
							{
								"f3814386-6e59-48cb-b635-4257b420bae2",
								true,
							},
						},
						name = "Update final-trash reserves",
						uuid = "402b408f-70ca-6abf-96a4-0b1d46389d9f",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sil'dihn Criterion/Savage",
						uuid = "73cb3bfc-14dc-ea20-a6bb-933fbd0660c7",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "-- true exactly when the script below would change something\nlocal C,S=SildihnControlConfig,data.sildihnControl\nif not C or C.fileApiVersion~=1 or not S then return true end\nif next(S.owned)~=nil or S.held then return true end\nif not (TensorCore.API.TensorACR.isAutoSimCapable() and TensorCore.API.TensorACR.isAutoSimReady()) then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p then return false end\nlocal t=TensorCore.mGetTarget()\nif not t or not t.hp or t.hp.current<=0 or not t.attackable then return false end\nif not (S.p1groups[t.contentid] or S.p2ids[t.contentid]) then return false end\nreturn not not ((p.job==25 and C.reserveLL) or (p.job~=25 and C.reserveCD))",
						dequeueIfLuaFalse = true,
						name = "Reserve work to do",
						uuid = "f3814386-6e59-48cb-b635-4257b420bae2",
						version = 3,
					},
				},
			},
			displayPath = "AutoSim / encounter settings",
			name = "[AutoSim] Final-trash cooldown reserves",
			throttleTime = 500,
			timeout = 1,
			uuid = "be566fe1-c891-2a07-8613-21b34066f002",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if not SildihnZelessMirrorPreferences then\n local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n local path=folder..[[Sildihn.ZelessMirrors.lua]]\n local C={quadrant=1,enabled=true}\n if FileExists(path) then\n  local saved=FileLoad(path)\n  if type(saved)=='table' then\n   if type(saved.quadrant)=='number' and saved.quadrant>=1 and saved.quadrant<=5 and saved.quadrant%1==0 then C.quadrant=saved.quadrant end\n   if type(saved.enabled)=='boolean' then C.enabled=saved.enabled end\n  end\n end\n function C.save()\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(path,{quadrant=C.quadrant,enabled=C.enabled})\n end\n SildihnZelessMirrorPreferences=C;C.save()\nend\nif not SildihnControlConfig or SildihnControlConfig.fileApiVersion~=1 then\n local C=SildihnControlConfig or {reserveLL=true,reserveCD=true,countdownTarget=true,diagnostics=true,silkieNormal=283,silkieSavage=288,gladiator=285}\n C.keys={\"reserveLL\",\"reserveCD\",\"countdownTarget\",\"diagnostics\",\"silkieNormal\",\"silkieSavage\",\"gladiator\"}\n C.path=GetLuaModsPath()..[[TensorReactions\\Settings\\Sildihn.AutoSim.lua]]\n if not SildihnControlConfig and FileExists(C.path) then\n  local saved=FileLoad(C.path)\n  if type(saved)==\"table\" then\n   for _,key in ipairs(C.keys) do\n    local v=saved[key]\n    if type(v)==type(C[key]) and (type(v)~=\"number\" or (v==v and v>-math.huge and v<math.huge)) then C[key]=v end\n   end\n  end\n end\n function C.save()\n  local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local values={}\n  for _,key in ipairs(C.keys) do values[key]=C[key] end\n  FileSave(C.path,values)\n  C.status=\"Saved. Changes apply next combat.\"\n end\n C.fileApiVersion=1\n C.save()\n SildihnControlConfig=C\nend\nlocal C=SildihnControlConfig\nlocal p=TensorCore.mGetPlayer()\nif p and p.incombat then self.used=true;return end\nlocal visible=GUI:Begin(\"Sil'dihn - AutoSim settings\")\nif visible then\n local v,changed\n v,changed=GUI:Checkbox(\"Reserve Ley Lines on final trash\",C.reserveLL);if changed then C.reserveLL=v;C.save() end\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Stops new Ley Lines uses on the final trash group before Silkie and the last two Armor/Dullahan enemies before Gladiator. Existing Ley Lines continue. Preserves available charges; cannot create one already spent. No charge-count API is assumed.\") end\n v,changed=GUI:Checkbox(\"Other jobs: reserve offensive CDs on final trash\",C.reserveCD);if changed then C.reserveCD=v;C.save() end\n v,changed=GUI:Checkbox(\"Countdown boss targeting (Start Combat off)\",C.countdownTarget);if changed then C.countdownTarget=v;C.save() end\n v,changed=GUI:Checkbox(\"Write diagnostics\",C.diagnostics);if changed then C.diagnostics=v;C.save() end\n v,changed=GUI:SliderInt(\"Silkie Criterion kill estimate (s)\",C.silkieNormal,180,450);if changed then C.silkieNormal=v;C.save() end\n v,changed=GUI:SliderInt(\"Silkie Savage kill estimate (s)\",C.silkieSavage,180,450);if changed then C.silkieSavage=v;C.save() end\n v,changed=GUI:SliderInt(\"Gladiator provisional kill estimate (s)\",C.gladiator,180,450);if changed then C.gladiator=v;C.save() end\nlocal roleFile = GetLuaModsPath() .. [[TensorReactions\\Settings\\Sildihn.GladiatorRole.lua]]\nif _G.SildihnGladiatorTetherRole == nil then\n local saved = FileExists(roleFile) and FileLoad(roleFile)\n local role = type(saved) == \"table\" and saved.role\n _G.SildihnGladiatorTetherRole = (role == 2 or role == 3) and role or 1\nend\n local role = GUI:Combo(\"Gladiator tether role\", _G.SildihnGladiatorTetherRole,\n  {\"Auto (job)\", \"Tank / melee - North\", \"Healer / ranged - South\"})\n if GUI:IsItemHovered() then\n  GUI:SetTooltip(\"Changes the Gladiator Monument tether side. Choose Tank / melee if playing fake melee.\")\n end\n if (role == 1 or role == 2 or role == 3) and role ~= _G.SildihnGladiatorTetherRole then\n  _G.SildihnGladiatorTetherRole = role\n  local folder = GetLuaModsPath() .. [[TensorReactions\\Settings\\]]\n  if not FolderExists(folder) then FolderCreate(folder) end\n  FileSave(roleFile, {role=role})\n end\n GUI:Separator()\n GUI:Text(\"Zeless - second mirrors\")\n local M=SildihnZelessMirrorPreferences\n local enabled,changed=GUI:Checkbox(\"Four safe-tile guidance\",M.enabled)\n if changed then M.enabled=enabled;M.save() end\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Second mirrors only: waits for all three portal destinations, then marks your assigned safe tile. First mirrors are unchanged.\") end\n local quadrant=GUI:Combo(\"Second mirrors quadrant\",M.quadrant,{\"Auto (job)\",\"Northwest - Tank\",\"Northeast - Melee\",\"Southwest - Healer\",\"Southeast - Ranged\"})\n if GUI:IsItemHovered() then GUI:SetTooltip(\"Matches the linked four-tiles plan. Override Auto when playing fake melee or using different party assignments.\") end\n if quadrant and quadrant>=1 and quadrant<=5 and quadrant~=M.quadrant then M.quadrant=quadrant;M.save() end\n GUI:Text(\"Opening cones + Total Wash 2: physical ranged.\")\n GUI:Text(\"Total Wash 2 + 4: caster Addle.\")\nend\nGUI:End()\nself.used=true",
						conditions = 
						{
							
							{
								"d00a85c1-65ee-f057-97a5-88be8e45c318",
								true,
							},
							
							{
								"a7943c5d-859c-44d5-9729-4c057166b370",
								true,
							},
						},
						name = "Show Sil'dihn settings",
						uuid = "a8507915-696e-a5eb-b909-e6857bc3b170",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sil'dihn Criterion/Savage",
						uuid = "d00a85c1-65ee-f057-97a5-88be8e45c318",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "a7943c5d-859c-44d5-9729-4c057166b370",
						version = 3,
					},
				},
			},
			displayPath = "AutoSim / encounter settings",
			eventType = 13,
			name = "[AutoSim] Sil'dihn settings",
			timeout = 1,
			uuid = "51a661b6-2d93-3cd1-9476-d5615ad47109",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.sildihnControl\nif not s then return end\ns.wash(eventArgs)\nself.used=true",
						conditions = 
						{
							
							{
								"6610ad3d-6757-5ce4-9983-7155c902208e",
								true,
							},
							
							{
								"0ad16b94-9585-a905-8a56-88fbbe30e567",
								true,
							},
						},
						name = "Record every Total Wash",
						uuid = "90ec8431-885b-b605-ae94-d67a5d9defcf",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sil'dihn Criterion/Savage",
						uuid = "6610ad3d-6757-5ce4-9983-7155c902208e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Event",
						dequeueIfLuaFalse = true,
						eventArgOptionType = 3,
						eventArgType = 2,
						name = "Total Wash cast",
						spellIDList = 
						{
							30544,
							30579,
						},
						uuid = "0ad16b94-9585-a905-8a56-88fbbe30e567",
						version = 3,
					},
				},
			},
			displayPath = "AutoSim / encounter settings",
			eventType = 3,
			name = "[Mit] Silkie - Capture wash sequence",
			uuid = "66bba7eb-63a9-bbb2-880e-de69eb8334bf",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "if not SildihnControlConfig or SildihnControlConfig.fileApiVersion~=1 then\n local C=SildihnControlConfig or {reserveLL=true,reserveCD=true,countdownTarget=true,diagnostics=true,silkieNormal=283,silkieSavage=288,gladiator=285}\n C.keys={\"reserveLL\",\"reserveCD\",\"countdownTarget\",\"diagnostics\",\"silkieNormal\",\"silkieSavage\",\"gladiator\"}\n C.path=GetLuaModsPath()..[[TensorReactions\\Settings\\Sildihn.AutoSim.lua]]\n if not SildihnControlConfig and FileExists(C.path) then\n  local saved=FileLoad(C.path)\n  if type(saved)==\"table\" then\n   for _,key in ipairs(C.keys) do\n    local v=saved[key]\n    if type(v)==type(C[key]) and (type(v)~=\"number\" or (v==v and v>-math.huge and v<math.huge)) then C[key]=v end\n   end\n  end\n end\n function C.save()\n  local folder=GetLuaModsPath()..[[TensorReactions\\Settings\\]]\n  if not FolderExists(folder) then FolderCreate(folder) end\n  local values={}\n  for _,key in ipairs(C.keys) do values[key]=C[key] end\n  FileSave(C.path,values)\n  C.status=\"Saved. Changes apply next combat.\"\n end\n C.fileApiVersion=1\n C.save()\n SildihnControlConfig=C\nend\nlocal C=SildihnControlConfig\ngStartCombat=false\ndata.sildihnPrecast={deadline=eventArgs.timeQueued+eventArgs.time*1000,cancelled=false}\nlocal s=data.sildihnControl;if s then s.log(\"countdown boss selection; Start Combat=false\") end\nself.used=true",
						conditions = 
						{
							
							{
								"f736a04d-c4c2-835d-b258-30de54e9f54b",
								true,
							},
							
							{
								"53bd6af5-72bf-9d05-bff0-a7e3a7966c40",
								false,
							},
							
							{
								"5d39a723-153c-46ba-a1ab-802182ab9f2a",
								true,
							},
							
							{
								"37bec848-26df-b674-9751-7d9fd9e5a3ea",
								true,
							},
						},
						name = "Keep Start Combat off",
						uuid = "ed3fe1d4-ddc9-0e46-9bea-985fe4ba6039",
						version = 2.1,
					},
				},
				
				{
					data = 
					{
						aType = "Misc",
						conditions = 
						{
							
							{
								"f736a04d-c4c2-835d-b258-30de54e9f54b",
								true,
							},
							
							{
								"53bd6af5-72bf-9d05-bff0-a7e3a7966c40",
								false,
							},
							
							{
								"5d39a723-153c-46ba-a1ab-802182ab9f2a",
								true,
							},
							
							{
								"37bec848-26df-b674-9751-7d9fd9e5a3ea",
								true,
							},
							
							{
								"1bdbb258-42e5-01d0-bc4d-d050bdb3e45c",
								true,
							},
							
							{
								"058fe45c-9a1d-00f2-b080-cfc89ca6f910",
								true,
							},
						},
						name = "Select boss for precast",
						setTarget = true,
						targetType = "Detection Target",
						uuid = "942c1464-08ea-6318-82be-8211ba2a2ad5",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sil'dihn Criterion/Savage",
						uuid = "f736a04d-c4c2-835d-b258-30de54e9f54b",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 7,
						uuid = "53bd6af5-72bf-9d05-bff0-a7e3a7966c40",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local c=SildihnControlConfig\nreturn not not (c==nil or c.countdownTarget)",
						name = "Countdown targeting enabled",
						uuid = "37bec848-26df-b674-9751-7d9fd9e5a3ea",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local s=data.sildihnPrecast\nreturn s and not s.cancelled and Now()<s.deadline",
						name = "Countdown still active",
						uuid = "1bdbb258-42e5-01d0-bc4d-d050bdb3e45c",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e=TensorCore.mGetEntity(eventArgs.detectionTargetID)\nlocal p=TensorCore.mGetPlayer()\nreturn e and p and (e.contentid==11369 or e.contentid==11387) and e.attackable and e.targetable and e.hp.current>0 and TensorCore.getDistance2d(p.pos,e.pos)<=60+e.hitradius",
						name = "Nearby main Silkie or Gladiator",
						uuid = "fc271275-4adc-0de0-9063-f14475b0b073",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Filter",
						conditions = 
						{
							
							{
								"fc271275-4adc-0de0-9063-f14475b0b073",
								true,
							},
						},
						filterTargetType = "Enemy",
						name = "Nearest eligible boss",
						uuid = "058fe45c-9a1d-00f2-b080-cfc89ca6f910",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "5d39a723-153c-46ba-a1ab-802182ab9f2a",
						version = 3,
					},
				},
			},
			displayPath = "AutoSim / encounter settings",
			eventType = 16,
			name = "[AutoSim] Countdown target boss only",
			timeout = 30,
			uuid = "d79466c3-a1f3-2c05-9263-b1cc68ef940d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.sildihnPrecast;if s then s.cancelled=true end\nself.used=true",
						conditions = 
						{
							
							{
								"85bd1e39-0113-e420-ab65-9df59c9a98f3",
								true,
							},
						},
						name = "Cancel countdown selection",
						uuid = "f9d8a907-ac1f-c8d3-833f-257070e4ed08",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Self",
						conditionType = 12,
						dequeueIfLuaFalse = true,
						localMapIDList = 
						{
							1075,
							1076,
						},
						name = "Sil'dihn Criterion/Savage",
						uuid = "85bd1e39-0113-e420-ab65-9df59c9a98f3",
						version = 3,
					},
				},
			},
			displayPath = "AutoSim / encounter settings",
			eventType = 17,
			name = "[AutoSim] Countdown target cancellation",
			timeout = 1,
			uuid = "9002aada-53ab-7027-a606-9f7a74cfee98",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local old=eventArgs.oldData\nlocal s=old and old.sildihnControl\nif s then s.restore() end\nself.used=true",
						name = "Restore owned cooldown settings",
						uuid = "2f1aaed3-8e7f-eafc-9132-534d2c5b50f6",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
			},
			displayPath = "AutoSim / encounter settings",
			eventType = 9,
			name = "[AutoSim] Reserve cleanup - wipe",
			timeout = 1,
			uuid = "3ce09e45-a8d3-ce01-9f73-dc014d2c3b1d",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local s=data.sildihnControl\nif s then s.restore() end\nself.used=true",
						name = "Restore owned cooldown settings",
						uuid = "74bcd932-77be-60b7-b6ce-f795c408e2d5",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
			},
			displayPath = "AutoSim / encounter settings",
			eventType = 11,
			name = "[AutoSim] Reserve cleanup - map",
			timeout = 1,
			uuid = "e4629fd2-d8a2-fb64-9d52-bca920c1e4fb",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local state = data.sildihnAutoSim[4232]\nlocal p = TensorCore.mGetPlayer()\nlocal boss = TensorCore.mGetEntity(eventArgs.entityID)\nif state.firstRingChecked or not p or not p.pos or not boss or not boss.pos then\n    self.used = true\n    return\nend\nstate.firstRingChecked = true\nlocal radius = (eventArgs.spellID - 30623) * 5 + 8\nlocal distance = TensorCore.getDistance2d(p.pos, boss.pos)\nlocal needed = radius + 0.75 - distance\nif needed > 0 then\n    local api = TensorCore.API.TensorACR\n    local now = api.getAutoSimTime()\n    local start = now + 0.75\n    local finish = math.min(start + math.max(0.5, needed / 5 + 0.25), now + eventArgs.channelTimeMax - 0.45)\n    if finish > start then api.addAutoSimPhase(\"CasterDowntime\", start, finish) end\nend\nself.used = true",
						conditions = 
						{
							
							{
								"7aa5b0d2-af9f-4d46-8bb8-8f7d481ccc57",
								true,
							},
							
							{
								"05a4be3b-b934-4da5-a745-8a131f15bd4e",
								true,
							},
							
							{
								"1b796738-c3e9-c8c0-83de-c101ad1b5181",
								true,
							},
						},
						name = "Forecast move only if inside ring",
						uuid = "26f710b0-c074-3ef7-b974-8b8c30341f8d",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e = eventArgs\nif e.entityContentID ~= 11387 or (e.spellID ~= 30623 and e.spellID ~= 30624 and e.spellID ~= 30625) then return false end\nlocal p = TensorCore.mGetPlayer()\nif not p or p.localmapid ~= 1076 or not p.alive or not p.incombat then return false end\nlocal state = data.sildihnAutoSim and data.sildihnAutoSim[4232]\nif not state or not state.done or state.firstRingChecked then return false end\nlocal now = TensorCore.API.TensorACR.getAutoSimTime()\nreturn type(now) == \"number\" and now >= 94 and now <= 106",
						dequeueIfLuaFalse = true,
						name = "First Savage Ring and active forecast",
						uuid = "1b796738-c3e9-c8c0-83de-c101ad1b5181",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "05a4be3b-b934-4da5-a745-8a131f15bd4e",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1076,
						name = "Map 1076",
						uuid = "7aa5b0d2-af9f-4d46-8bb8-8f7d481ccc57",
						version = 3,
					},
				},
			},
			displayPath = "AutoSim / encounter settings",
			eventType = 3,
			name = "[AutoSim] Gladiator Savage - Ring move out by radius",
			timeout = 1,
			uuid = "243eba25-49e3-e56f-8351-021b685633b3",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "local e = eventArgs\nlocal player = TensorCore.mGetPlayer()\nlocal api = TensorCore.API.TensorACR\nlocal now = api.getAutoSimTime()\nlocal remaining = (e.startTime - Now()) / 1000 + e.duration\nif not player or not player.pos or type(now) ~= \"number\" or now <= 0 or remaining <= 0.6 then\n    self.used = true\n    return\nend\nlocal start, finish\nif e.aoeID == 31107 then\n    -- Spread during the first part of the cast, then resume casting.\n    start, finish = now + 0.25, now + math.min(1.6, remaining - 0.35)\nelse\n    local origin = {x=e.x,y=player.pos.y,z=e.z}\n    local distance = TensorCore.getDistance2d(origin, player.pos)\n    local angle = TensorCore.getHeadingToTarget(origin, player.pos)\n    if distance <= e.aoeLength and (distance < 0.1 or math.cos(angle-e.heading) >= math.cos(math.pi/4)) then\n        start, finish = now + 0.15, now + math.min(1.5, remaining - 0.2)\n    end\nend\nif start and finish > start then\n    api.addAutoSimPhase(\"CasterDowntime\", start, finish)\nend\nself.used = true",
						conditions = 
						{
							
							{
								"bc9ed36d-05af-4177-bb3b-d6fc2988081c",
								true,
							},
							
							{
								"c73b538e-9c07-44b3-8c73-55a71e9d42ca",
								true,
							},
							
							{
								"3a83eaaa-b118-4b34-8c6d-429ce021ec6d",
								true,
							},
						},
						name = "Forecast short Armor movement",
						uuid = "fda9ffce-9830-bf3d-a78b-3deeb1a8c009",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local e = eventArgs\nif e.contentID ~= 11515 or (e.aoeID ~= 31107 and e.aoeID ~= 31106) then return false end\nlocal p = TensorCore.mGetPlayer()\nreturn p ~= nil and p.localmapid == 1076 and p.job == 25 and p.alive == true and p.incombat == true",
						dequeueIfLuaFalse = true,
						name = "Savage Armor cast on BLM",
						uuid = "3a83eaaa-b118-4b34-8c6d-429ce021ec6d",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local A=TensorCore.API.TensorACR\nreturn A.isAutoSimCapable()==true and A.isAutoSimReady()==true",
						name = "AutoSim ACR ready",
						uuid = "c73b538e-9c07-44b3-8c73-55a71e9d42ca",
						version = 3,
					},
				},
				
				{
					data = 
					{
						category = "Self",
						conditionType = 8,
						dequeueIfLuaFalse = true,
						localmapid = 1076,
						name = "Map 1076",
						uuid = "bc9ed36d-05af-4177-bb3b-d6fc2988081c",
						version = 3,
					},
				},
			},
			displayPath = "AutoSim / encounter settings",
			eventType = 18,
			name = "[AutoSim] Savage Armor - Spread and personal cone movement",
			timeout = 1,
			uuid = "a05e88e7-9d5b-85f0-aea4-169e648b3f63",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Silkie",
			uuid = "91bdcbe8-923f-fc46-96c7-c9209e6159d1",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Silkie",
			name = "Waymarks",
			uuid = "9de84502-723e-ee1f-95c4-82350232affd",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "SildihnWaymarkRuntime=SildihnWaymarkRuntime or {}\nlocal runtime=SildihnWaymarkRuntime\nif not runtime.silkie then\n    runtime.silkie={stage=\"inspect\",started=Now(),marks={\n\n        {id=1,x=-335,y=471,z=-160},\n        {id=2,x=-322.436,y=470.999,z=-155.215},\n        {id=3,x=-335.002,y=470.999,z=-142.475},\n        {id=4,x=-347.483,y=470.999,z=-155.007},\n        {id=5,x=-328,y=471,z=-166},\n        {id=6,x=-329.004,y=470.999,z=-148.901},\n        {id=7,x=-340.842,y=470.999,z=-149.009},\n        {id=8,x=-342,y=471,z=-166},\n    }}\nend\nlocal state=runtime.silkie\nlocal now=Now()\nlocal activeCount,correctCount=0,0\nfor _,mark in ipairs(state.marks) do\n    local x,y,z,active=Argus.getWaymarkInfo(mark.id)\n    if active then\n        activeCount=activeCount+1\n        if math.abs(x-mark.x)<0.1 and math.abs(y-mark.y)<0.15 and math.abs(z-mark.z)<0.1 then\n            correctCount=correctCount+1\n        end\n    end\nend\nlocal function submit(removal)\n    state.results={}\n    for _,mark in ipairs(state.marks) do\n        local _,_,_,active=Argus.getWaymarkInfo(mark.id)\n        if not removal or active then\n            local action=ActionList:Get(15,mark.id-1)\n            local accepted=action and action:Cast(mark.x,mark.y,mark.z)\n            state.results[mark.id]={accepted=accepted==true,time=Now()}\n            d(\"[Sil'dihn waymarks] Silkie \"..state.stage..\" marker=\"..mark.id..\" accepted=\"..tostring(accepted))\n        end\n    end\nend\nif correctCount==8 then\n    state.done=true\n    state.confirmed=8\n    d(\"[Sil'dihn waymarks] All eight Silkie waymarks confirmed.\")\nelseif now-state.started>20000 then\n    state.done=true\n    state.confirmed=correctCount\n    d(\"[Sil'dihn waymarks] Timed out at \"..state.stage..\"; active=\"..activeCount..\"; correct=\"..correctCount)\n    TensorCore.addAlertText(4000,\"Silkie waymark placement incomplete\",1.3,2,false)\nelseif state.stage==\"inspect\" then\n    if activeCount==0 then\n        state.stage=\"wait_placed\"\n        state.placedAt=now\n        submit(false)\n    else\n        state.stage=\"wait_removed\"\n        submit(true)\n    end\nelseif state.stage==\"wait_removed\" and activeCount==0 then\n    state.removedAt=now\n    state.stage=\"delay\"\nelseif state.stage==\"delay\" and now-state.removedAt>=1500 then\n    if activeCount~=0 then\n        state.done=true\n        d(\"[Sil'dihn waymarks] Markers changed during removal delay. Stopped.\")\n    else\n        state.stage=\"wait_placed\"\n        state.placedAt=now\n        submit(false)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"f0cc842b-7ce4-4e1a-b11c-2d50f88a081b",
								true,
							},
						},
						name = "Silkie - apply waymarks on approach",
						uuid = "259a6d44-b0a6-716f-a3ff-58b560bf557e",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local state=SildihnWaymarkRuntime\nif state and state.silkie and state.silkie.done then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or (p.localmapid~=1075 and p.localmapid~=1076) or p.incombat or not p.alive or not p.pos then return false end\nif state and state.silkie then return true end\nlocal dx,dy,dz=p.pos.x+335,p.pos.y-471,p.pos.z+165\nreturn dx*dx+dz*dz<=1225 and math.abs(dy)<6",
						dequeueIfLuaFalse = true,
						name = "Relevant instance and state",
						uuid = "f0cc842b-7ce4-4e1a-b11c-2d50f88a081b",
						version = 3,
					},
				},
			},
			displayPath = "Silkie/Waymarks",
			name = "Silkie - apply waymarks on approach",
			throttleTime = 500,
			timeout = 3,
			uuid = "e57ffb5d-545e-951b-80aa-a0a0516ad034",
			version = 2,
		},
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "SildihnWaymarkRuntime=nil\nself.used=true",
						conditions = 
						{
							
							{
								"e2814639-0f6d-33ba-8d8d-e863066d479f",
								true,
							},
						},
						name = "Silkie - reset waymark placement on instance exit",
						uuid = "236e65f4-d979-589b-8ffa-8072c3fe5487",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local p=TensorCore.mGetPlayer()\nreturn SildihnWaymarkRuntime ~= nil and p ~= nil and p.localmapid~=1075 and p.localmapid~=1076",
						dequeueIfLuaFalse = true,
						name = "Relevant instance and state",
						uuid = "e2814639-0f6d-33ba-8d8d-e863066d479f",
						version = 3,
					},
				},
			},
			displayPath = "Silkie/Waymarks",
			eventType = 11,
			name = "Silkie - reset waymark placement on instance exit",
			throttleTime = 500,
			timeout = 1,
			uuid = "eeaf8228-a7e3-3869-b3d3-e45b089c3e60",
			version = 2,
		},
	},
	
	{
		data = 
		{
			displayPath = "",
			name = "Gladiator",
			uuid = "bc2b74d7-54c7-868e-b856-ecce1a85bd3d",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			displayPath = "Gladiator",
			name = "Waymarks",
			uuid = "7209f2ca-5baa-6ce1-896e-75490f67029b",
		},
		objectType = "folder",
	},
	
	{
		data = 
		{
			actions = 
			{
				
				{
					data = 
					{
						aType = "Lua",
						actionLua = "SildihnWaymarkRuntime=SildihnWaymarkRuntime or {}\nlocal runtime=SildihnWaymarkRuntime\nif not runtime.gladiator then\n    runtime.gladiator={stage=\"inspect\",started=Now(),marks={\n        {id=1,x=-35.021,y=521.004,z=-280.200},\n        {id=2,x=-25.739,y=521.004,z=-270.905},\n        {id=3,x=-34.999,y=521.004,z=-261.825},\n        {id=4,x=-44.364,y=521.004,z=-270.939},\n        {id=5,x=-15.903,y=521.004,z=-289.775},\n        {id=6,x=-16.384,y=521.004,z=-252.264},\n        {id=7,x=-53.594,y=521.004,z=-252.188},\n        {id=8,x=-53.593,y=521.004,z=-288.410},\n    }}\nend\nlocal state=runtime.gladiator\nlocal now=Now()\nlocal activeCount,correctCount=0,0\nfor _,mark in ipairs(state.marks) do\n    local x,y,z,active=Argus.getWaymarkInfo(mark.id)\n    if active then\n        activeCount=activeCount+1\n        if math.abs(x-mark.x)<0.1 and math.abs(y-mark.y)<0.15 and math.abs(z-mark.z)<0.1 then\n            correctCount=correctCount+1\n        end\n    end\nend\nlocal function submit(removal)\n    state.results={}\n    for _,mark in ipairs(state.marks) do\n        local _,_,_,active=Argus.getWaymarkInfo(mark.id)\n        if not removal or active then\n            local action=ActionList:Get(15,mark.id-1)\n            local accepted=action and action:Cast(mark.x,mark.y,mark.z)\n            state.results[mark.id]={accepted=accepted==true,time=Now()}\n            d(\"[Sil'dihn waymarks] Gladiator \"..state.stage..\" marker=\"..mark.id..\" accepted=\"..tostring(accepted))\n        end\n    end\nend\nif correctCount==8 then\n    state.done=true\n    state.confirmed=8\n    d(\"[Sil'dihn waymarks] All eight Gladiator waymarks confirmed.\")\nelseif now-state.started>20000 then\n    state.done=true\n    state.confirmed=correctCount\n    d(\"[Sil'dihn waymarks] Timed out at \"..state.stage..\"; active=\"..activeCount..\"; correct=\"..correctCount)\n    TensorCore.addAlertText(4000,\"Gladiator waymark placement incomplete\",1.3,2,false)\nelseif state.stage==\"inspect\" then\n    if activeCount==0 then\n        state.stage=\"wait_placed\"\n        state.placedAt=now\n        submit(false)\n    else\n        state.stage=\"wait_removed\"\n        submit(true)\n    end\nelseif state.stage==\"wait_removed\" and activeCount==0 then\n    state.removedAt=now\n    state.stage=\"delay\"\nelseif state.stage==\"delay\" and now-state.removedAt>=1500 then\n    if activeCount~=0 then\n        state.done=true\n        d(\"[Sil'dihn waymarks] Markers changed during removal delay. Stopped.\")\n    else\n        state.stage=\"wait_placed\"\n        state.placedAt=now\n        submit(false)\n    end\nend\nself.used=true",
						conditions = 
						{
							
							{
								"4eb39e6c-82c4-109f-91c1-400595008577",
								true,
							},
						},
						name = "Apply and verify Gladiator waymarks",
						uuid = "e668c456-163a-e895-aa83-df0041851558",
						version = 2.1,
					},
				},
			},
			conditions = 
			{
				
				{
					data = 
					{
						category = "Lua",
						conditionLua = "local state=SildihnWaymarkRuntime\nif state and state.gladiator and state.gladiator.done then return false end\nlocal p=TensorCore.mGetPlayer()\nif not p or (p.localmapid~=1075 and p.localmapid~=1076) or p.incombat or not p.alive or not p.pos then return false end\nif state and state.gladiator then return true end\nlocal dx,dy,dz=p.pos.x+35,p.pos.y-521.004,p.pos.z+281\nreturn dx*dx+dz*dz<=1225 and math.abs(dy)<6",
						dequeueIfLuaFalse = true,
						name = "Criterion normal or savage, Gladiator approach",
						uuid = "4eb39e6c-82c4-109f-91c1-400595008577",
						version = 3,
					},
				},
			},
			displayPath = "Gladiator/Waymarks",
			name = "Gladiator - apply waymarks on approach",
			throttleTime = 500,
			timeout = 3,
			uuid = "bfa5d58b-938d-0e45-9869-48762737ccdf",
			version = 2,
		},
	}, 
	inheritedProfiles = 
	{
		"Fight Timer",
	},
}



return tbl