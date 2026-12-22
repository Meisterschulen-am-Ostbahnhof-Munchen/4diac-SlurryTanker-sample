<?xml version="1.0" encoding="UTF-8"?>
<AdapterType Name="ACTIS" Comment="CTIS coupling between the firmware FB CTIS_LINK (plug) and the application (socket, e.g. CTIS_LINK_SPLIT)">
	<Identification Standard="61499-1" Description="Copyright (c) 2026 HR Agrartechnik GmbH&#10;&#10;This program and the accompanying materials are made available under the terms of the Eclipse Public License 2.0 which is available at https://www.eclipse.org/legal/epl-2.0/&#10;&#10;SPDX-License-Identifier: EPL-2.0&#10;&#10;Plug side = firmware (FB CTIS_LINK), socket side = application. Outputs go from the firmware to the application (PEER, RCMD), inputs from the application to the firmware (SET, CMD).&#10;Partner slots 1 and 2 are fixed: a partner keeps its slot by its NAME, also after an address change. CompCon (compressor unit, Compressor Control) is a normal partner with DevClass 13.">
	</Identification>
	<VersionInfo Version="1.0" Author="Franz Höpfinger" Organization="Meisterschulen am Ostbahnhof, München" Date="2026-11-30" Remarks="initial API and implementation and/or initial documentation">
	</VersionInfo>
	<CompilerInfo packageName="logiBUS::ctis">
	</CompilerInfo>
	<InterfaceList>
		<EventInputs>
			<Event Name="SET" Type="Event" Comment="own state, sent every 200 ms">
				<With Var="Compressor"/>
				<With Var="PumpUp"/>
				<With Var="PumpDown"/>
				<With Var="DiagPage"/>
				<With Var="VtActivated"/>
			</Event>
			<Event Name="CMD" Type="Event" Comment="command to the partners, sent once">
				<With Var="Command"/>
			</Event>
		</EventInputs>
		<EventOutputs>
			<Event Name="PEER" Type="Event" Comment="state of the two partners changed">
				<With Var="Online1"/>
				<With Var="SA1"/>
				<With Var="DevClass1"/>
				<With Var="Compressor1"/>
				<With Var="PumpUp1"/>
				<With Var="PumpDown1"/>
				<With Var="DiagPage1"/>
				<With Var="VtActivated1"/>
				<With Var="Online2"/>
				<With Var="SA2"/>
				<With Var="DevClass2"/>
				<With Var="Compressor2"/>
				<With Var="PumpUp2"/>
				<With Var="PumpDown2"/>
				<With Var="DiagPage2"/>
				<With Var="VtActivated2"/>
			</Event>
			<Event Name="RCMD" Type="Event" Comment="a partner sent a command that passed the checks (edge, both VT activated, TAN)">
				<With Var="RCommand"/>
				<With Var="RSlot"/>
			</Event>
		</EventOutputs>
		<InputVars>
			<VarDeclaration Name="Compressor" Type="BOOL" Comment="I need the compressor"/>
			<VarDeclaration Name="PumpUp" Type="BOOL" Comment="own valve UP (street) active"/>
			<VarDeclaration Name="PumpDown" Type="BOOL" Comment="own valve DOWN (field) active"/>
			<VarDeclaration Name="DiagPage" Type="BOOL" Comment="on the configuration page, the partner follows"/>
			<VarDeclaration Name="VtActivated" Type="BOOL" Comment="own VT client active; commands only pass when both sides have it"/>
			<VarDeclaration Name="Command" Type="USINT" Comment="command to the partners: 1 = street, 2 = field, 3 = stop"/>
		</InputVars>
		<OutputVars>
			<VarDeclaration Name="Online1" Type="BOOL" Comment="partner 1 sends (timeout 600 ms)"/>
			<VarDeclaration Name="SA1" Type="USINT" Comment="source address of partner 1, 255 = never seen"/>
			<VarDeclaration Name="DevClass1" Type="USINT" Comment="Device Class of partner 1: 1 tractor, 11 trailer, 13 CompCon (compressor unit), 255 = never seen"/>
			<VarDeclaration Name="Compressor1" Type="BOOL" Comment="partner 1 needs the compressor"/>
			<VarDeclaration Name="PumpUp1" Type="BOOL" Comment="partner 1: valve UP active"/>
			<VarDeclaration Name="PumpDown1" Type="BOOL" Comment="partner 1: valve DOWN active"/>
			<VarDeclaration Name="DiagPage1" Type="BOOL" Comment="partner 1 is on the configuration page"/>
			<VarDeclaration Name="VtActivated1" Type="BOOL" Comment="partner 1: VT client active"/>
			<VarDeclaration Name="Online2" Type="BOOL" Comment="partner 2 sends (timeout 600 ms)"/>
			<VarDeclaration Name="SA2" Type="USINT" Comment="source address of partner 2, 255 = never seen"/>
			<VarDeclaration Name="DevClass2" Type="USINT" Comment="Device Class of partner 2: 1 tractor, 11 trailer, 13 CompCon (compressor unit), 255 = never seen"/>
			<VarDeclaration Name="Compressor2" Type="BOOL" Comment="partner 2 needs the compressor"/>
			<VarDeclaration Name="PumpUp2" Type="BOOL" Comment="partner 2: valve UP active"/>
			<VarDeclaration Name="PumpDown2" Type="BOOL" Comment="partner 2: valve DOWN active"/>
			<VarDeclaration Name="DiagPage2" Type="BOOL" Comment="partner 2 is on the configuration page"/>
			<VarDeclaration Name="VtActivated2" Type="BOOL" Comment="partner 2: VT client active"/>
			<VarDeclaration Name="RCommand" Type="USINT" Comment="accepted command of a partner: 1 = street, 2 = field, 3 = stop"/>
			<VarDeclaration Name="RSlot" Type="USINT" Comment="partner that sent it: 1 or 2"/>
		</OutputVars>
	</InterfaceList>
	<Attribute Name="eclipse4diac::core::TypeHash" Value="''"/>
</AdapterType>
