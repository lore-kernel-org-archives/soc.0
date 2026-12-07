Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656743;
	b=qznleV1IEEPsZXdmtA420vsU5YCr9SNxyjH1QPaA0iRjeYUxEYEEIhi8LTFiJoEuZkdK
	 H5ZDg/cW0YoGQSYCqFw4leEdetSbgPbGV+L1+4OxeavuO3yGpII5PXkVaQLc7GLxvmef8
	 up3ZUfBCNKuUIg5SpQvUDUEBR6cs0D6q7DsqdtRq+PMkklhIg0nblmk1T45QXH8SFL9hQ
	 bPyCsA4nrPqFjzfnwtVRnhwqAlnsnbfuvbkzxMqF5TwdFe/SN5HWZUBzH7Xy/6yMSoG9P
	 RFHgL+YVSx3tRhRPeaNcwRCRpAEbRa6HbiR9iMbrqaAL5aUbblGc+FplzAm2pskSb7Q==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656743;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=+RitRxVfJqF8YwLbv5p+u9UJ5VVbUCCFmFh2UByRTq4=;
	b=nGS12qOLgCJ04QfuyPAe3Afx0iyZvdlTish2yojhqF6h4103erGsDU1UI4PgKVdqhgtM
	 EGesLWXHUgEZfLAjDPfsyGvW20PTHXVS9No6b/H8Ad7gKTzfJtepwZj1R5Gp/XyHGGOTT
	 K++0M5Hzrzh6/E62mmUtj/YwgcmqpBBaiYmr9BW2P2X4HkjnYmz59LcMRGrYAvN9tTMLL
	 5pS0hg57S+B0TJruNHvqPw9oAz9LyjTaHXTmkhoxnmND4EaqXvE6pzoAvXTgl3AAmPd66
	 ENIBjNNrHnP/n/7FzKHu2ZwAGxsZ5lYP08zL8zxcnu5MBcSFXli57MUNHLY0fF7t1vQ==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dkim=pass header.d=monstr-eu.20260707.gappssmtp.com header.i=@monstr-eu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IK9q51Mo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F35BF606A681
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 15:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=monstr-eu.20260707.gappssmtp.com header.i=@monstr-eu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IK9q51Mo
Received: by smtp.kernel.org (Postfix)
	id A52E51F00936; Mon,  7 Dec 2026 15:19:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1796656742;
	b=UFE9PxSXUY7bkmoE1+ZpWBRBVYIwuEPFWMUuNQYJjxpQuXEHvVKSefT+HbtSD7GWe9O/
	 fISMGSlNoO8ogmXsiMExIialk81Oa1wpK4wd4X13GkeiIeY6cKlMa/ullUAEHfNE4Ad5l
	 O/4uRhL0XdbLnMy2DJeKorMb/Hn9EAevoFtCMztDzuPUSjlEuhMa+0Iu22SP0iW4T9dMj
	 zfoeZBjtr3fNwasVRizssn4CS4mIzbSkokSH0SfK9UcGZ4YOaSgysfglumBOhCYiq0c12
	 KFXJLn0XgiqlY8PsrzC4U9wwD79KNcb9CBSRxHZCpMPlIdRdxsNaJg4mVhSj/lgZ95g==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796656742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=+RitRxVfJqF8YwLbv5p+u9UJ5VVbUCCFmFh2UByRTq4=;
	b=i82nOdJlqdWxPy7io9pDS6SbvTbi8UKQtqwPF61tpILAdg/LKNHtF8qW1UTgWZnJ+aCq
	 el9FSgQUwNLsLXZRiwMi8fxdvpA69CkySY6ivzWuah+Fsy8myXLuC/S0BC1qBJe60wzHQ
	 54fUADlbLvxn+vmWtmzzMhb95ijoUyc5QVResKxX6DgKgCTqW1NkaIR312cDglsLvRVLi
	 nIBIJpg+LBlBVg6zJi293rcJuut53lJWkDzr/uDCspIYPBe2ixleu2lo5cR9UuxJFa/Wc
	 UM0HNYG9t5UouEO/v0r5I+Wl3vx6joDLgM6U0Qm3YA+rW4GuhadHVv1Mtjn6Q0wdoJw==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=monstr-eu.20260707.gappssmtp.com header.i=@monstr-eu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IK9q51Mo;
	dmarc=none header.from=monstr.eu;
	spf=none smtp.mailfrom=monstr.eu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E74491F00A07
	for <soc@kernel.org>; Mon,  7 Dec 2026 15:19:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=monstr-eu.20260707.gappssmtp.com header.i=@monstr-eu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IK9q51Mo
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org E74491F00A07
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=monstr.eu
Authentication-Results: smtp.kernel.org; spf=none smtp.mailfrom=monstr.eu
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67dabd38cdfso3136888d50.2
        for <soc@kernel.org>; Mon, 07 Dec 2026 07:19:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796656739; cv=none;
        d=google.com; s=arc-20260327;
        b=Ce2419NpWC+3Kei6f5LD0B+5IUf3yqFwdxs+l4KqP6zAxmj8IizkjlIBYrGmtbdqZN
         bPz8z+VdWg+VP85vel72hzBp/UV+0AfE0NpvG0BSoM0HS0liNsAyiDc14sdIugWgUwVY
         aKGkMVg/0xAeJKrNv9o0k1eytI7MCmNe3l99xbGH7zAOb+9L4frPikWf91ZfnW/hTvJm
         Hm+wjHw2Isg5bA3bxvJXyzHjVXU4SlE0fn7NDlmjnAIu+zPcgIoyHRObBf73z03jt/59
         mdW51aNsjkYoFqhwGd5CMOPGSqykEmRtOJkeS+DpuleraFqaMHHa3qIIlmfeA4R3bEw+
         rVTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=+RitRxVfJqF8YwLbv5p+u9UJ5VVbUCCFmFh2UByRTq4=;
        fh=USfxQ7v9YbbgbzUCK5rgK5xnF5L0usnYcuhWnAGI6mY=;
        b=K0ma0OMnrOGcX8a7DBQ5By20yqjFjwAxfIcQt/KsqcGLvnBGg8h5weIJzyA9vWBdfY
         53JnkrqEr0yAcc1oEXpGdtKYboeEaMf0bWQMsvePVzBV2X5EgvG1DIW1T55AJMjfflRy
         2XulTxVawfEtw80s9faBSoj/GZuZikPKSHfBLvAJsZP71C25uVuN7UVhWX+I7/3veW50
         VyP8DnseJleQKLVMqhs5hzGJPnK9YCB53PXQX5c1wgtlz422//yMadpjx3/DXArMQF3F
         WZAGmdDD65cTfSyzK3B0FdwgiuATzp+odqTnoswu8uYiaPogG50N+neBFzSJsUUM3LOl
         91LA==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=monstr-eu.20260707.gappssmtp.com; s=20260707; t=1796656739; x=1797261539; darn=kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+RitRxVfJqF8YwLbv5p+u9UJ5VVbUCCFmFh2UByRTq4=;
        b=IK9q51Mo+6vYuJUd9SrkjDKmYjHevZaXTiugg+pgWGrHoyv06m+97zz45V5bQqUoVe
         kXm35D25pfjZdKEfRdS0CtY9xgddiFM5ijd1nnZ3BdAirpXb84eRqzdsA/zZsQJ7ip19
         iQeGaMfdkbY8r3kSSGnN6hCX9+UGFpMhpqgEf1mJTi73LX6pCOzlO8ASTXPUtMtdH7Vx
         +WYBFkGOxgngWojz4fCgMYUWivs0uceH1XmQuml+GuMl8/GrtZOMwbkKx/jtMdhmqQ3J
         YK0QTPTy1Jdjo5swxoHkYfwNl68KBN/x0TBIZQDIV0BZ51wVUHWfDnF3mKIchC2hH7fI
         JaVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656739; x=1797261539;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+RitRxVfJqF8YwLbv5p+u9UJ5VVbUCCFmFh2UByRTq4=;
        b=SY41FYOMEPJ5Wts7d3iWssvS81WjA/OVC9d2X7R9ElhppJRWzpLsAXtsq3YojbZAfq
         tZB9FJtxAxVBBEHcP1UhYV02tesg9ShTUcdk4DclTFOs8e/tlj1SGYt3vuAZAHIMszKJ
         RPNhURJ/8p6ODax1DE5VgJ0EHFZ1tHRzlDvJqnBOqekX/tCmvMKNSwYlylZdPEzg4YEP
         ctqtv47MU1DW8nbrF1jfdv0NsSfR19m6K06qeVY0coZz8WNAL5M/pEwL8AeaMXlGCbs2
         GdC0Bh9OmEfEN5VPubsK8NMEQLcnTznYkBfmoEFZ3t31Be3yKREAhOYFr0VXnDUc+gEN
         UDKA==
X-Gm-Message-State: AB4q+uET/+RyZxF4yj9QXFyzGuptmBAXuCwu6uvOfANprMxVANAlZ6KI
	ZLrtxNQCt9i5040AsPIL9DRZiKDnCqL5B7JB2X82+mK2Eb+qVTL9utBBSf+c/7RU1Zcr7R8v9HR
	fEiGFCWK4A4jgBFeqL6bKGEudCwdM4BFuX/z6LtMsRuVygyjQmHsXbgzj6no=
X-Gm-Gg: AZFdTZfz6Q0XdjW0LZ1riSSmEZSFDATw1GZN5FJIqeQBTJnfSpQEQrm2KsDtAxevqUa
	sh4DZkP7jXe1Np+V+330KdLPfESHAg205UwCGTOgydBxXd31oijCk40ad4X4HiUsMw6fI4oTB+0
	ECJOgoEp/C/J6ggYu67xeaEPaEAMWbC4GRDaUDKwW3st8RTGWcq2ngb44mJTjAhNXmD/ejIsa3F
	CXEsi+/vtUn5iLOwm8LKsJr2uqsVXXvZJ9N0+DCTudC2+G2susxf/MOaJIy4XiyrkNlwxyHqe+G
	8iluvN7eMRwLlJnRmhVJZnZQPVX6rw9JAa9gmuYjAb/rjsbkhICN05cRhCKBxocZlaFCxQVQibX
	0pJrbFWgWmuYsnvW0MyJQDLSN2MLQffv2iZPcKRoOKUOnyOuTVB5f7sdT6K9KVmIpN5LYvZbi6V
	Fj7fGvshIZWQq3vyIbTLUZ0dEVS11pKw==
X-Received: by 2002:a05:690e:11cc:b0:67d:a253:ec51 with SMTP id
 956f58d0204a3-67f6ec4b410mr4766129d50.31.1796656739526; Mon, 07 Dec 2026
 07:18:59 -0800 (PST)
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Michal Simek <monstr@monstr.eu>
Date: Mon, 7 Dec 2026 16:18:47 +0100
X-Gm-Features: Aa3M54rEhAdXECUZ7xBoWT5rL3ASLKnkz0Ktc99LkY2Q5_mFdhXnpLpCg20thOM
Message-ID: <CAHTX3d+b3TLG=UaCNC+UJUHYWKirk6mUmsUbo-DxtocoFy7+qQ@mail.gmail.com>
Subject: [GIT PULL] arm: AMD/Xilinx DT changes for v7.5
To: SoC Team <soc@kernel.org>, linux-arm <linux-arm-kernel@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"

Hi,

please pull these DT changes to your tree. It is arm32 and arm64
together. If you want me to split it to two
pull requests please let me know.

Thanks,
Michal

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://github.com/Xilinx/linux-xlnx.git tags/zynqmp-dt-for-7.5

for you to fetch changes up to 3563507bbc77376ac97c7c6a785443e7420e3baa:

  arm64: versal-net: Remove cdns,is-dma property (2026-12-04 10:26:27 +0100)

----------------------------------------------------------------
arm64: Xilinx DT changes for 7.5

Zynq:
- Add description for AX7Z020B
- Setup reset-on-timeout for zc706

ZynqMP:
- Add description for VHIP6 and EdgeBoard FZ3A
- Describe QSPI in Parallella
- Clean #phy-cells properties
- Small DT fixes and alignments
- Fix RTC description

Versal:
- Add missing macros for reset

Versal NET:
- Disable MSI by default
- Add Sysmon and thermal description
- Remove undocumented property

----------------------------------------------------------------
Aleksander Jan Bajkowski (1):
      arm: dts: xilinx: parallella: Enable QSPI and NOR flash

Amit Kumar Mahapatra (2):
      arm64: versal-net: Add SysMon and thermal zone
      arm64: versal-net: Remove cdns,is-dma property

Harini T (1):
      arm64: zynqmp: dts: Add RTC clock nodes for ZynqMP

Jay Buddhabhatti (1):
      arm64: dts: xilinx: versal-net: Remove CPU idle states

Marek Vasut (2):
      dt-bindings: soc: xilinx: Document ifm ZynqMP VHIP6 EvalBoard
      arm64: zynqmp: Add ifm ZynqMP VHIP6 EvalBoard

Michal Simek (4):
      arm64: zynqmp: dts: Fix file descriptions to match actual filename
      arm64: zynqmp: Disable DP for Kria SOM
      arm64: zynqmp: dts: Drop incorrect #phy-cells from eth phy on KD240-revA
      ARM: zynq: zc706: Reset board on watchdog timeout

Pufan Jin (5):
      dt-bindings: vendor-prefixes: Add ALINX vendor prefix
      dt-bindings: soc: xilinx: Add ALINX EdgeBoard FZ3A
      arm64: zynqmp: Add ALINX EdgeBoard FZ3A
      dt-bindings: soc: xilinx: Add ALINX AX7Z020B board
      ARM: dts: zynq: Add ALINX AX7Z020B development board

Radhey Shyam Pandey (1):
      arm64: dts: versal-net: disable GIC ITS by default

Sandeep Reddy Ghanapuram (1):
      arm64: versal: dts: Add PCIe reset IDs

Steffen Trumtrar (1):
      arm64: dts: xilinx: drop unused #phy-cells from the DP83867 nodes

 Documentation/devicetree/bindings/soc/xilinx/xilinx.yaml   |  11 +
 Documentation/devicetree/bindings/vendor-prefixes.yaml     |   2 +
 arch/arm/boot/dts/xilinx/Makefile                          |   1 +
 arch/arm/boot/dts/xilinx/zynq-alinx-ac7z020.dtsi           |  71 ++++
 arch/arm/boot/dts/xilinx/zynq-alinx-ax7z020b.dts           | 146 ++++++++
 arch/arm/boot/dts/xilinx/zynq-parallella.dts               |  33 ++
 arch/arm/boot/dts/xilinx/zynq-zc706.dts                    |   4 +
 arch/arm64/boot/dts/xilinx/Makefile                        |   2 +
 arch/arm64/boot/dts/xilinx/versal-net.dtsi                 |  61 ++--
 arch/arm64/boot/dts/xilinx/xlnx-versal-resets.h            |   2 +
 arch/arm64/boot/dts/xilinx/zynqmp-alinx-edgeboard-fz3a.dts | 360
++++++++++++++++++++
 arch/arm64/boot/dts/xilinx/zynqmp-clk-ccf.dtsi             |  13 +
 arch/arm64/boot/dts/xilinx/zynqmp-sck-kd-g-revA.dtso       |   1 -
 arch/arm64/boot/dts/xilinx/zynqmp-sck-kr-g-revA.dtso       |   2 -
 arch/arm64/boot/dts/xilinx/zynqmp-sck-kr-g-revB.dtso       |   2 -
 arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revA.dtso       |   1 -
 arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revB.dtso       |   3 +-
 arch/arm64/boot/dts/xilinx/zynqmp-sm-k26-revA.dts          |   4 -
 arch/arm64/boot/dts/xilinx/zynqmp-vhip6-evalboard.dts      | 300
++++++++++++++++
 arch/arm64/boot/dts/xilinx/zynqmp-zcu102-revA.dts          |   1 -
 arch/arm64/boot/dts/xilinx/zynqmp-zcu102-revB.dts          |   1 -
 arch/arm64/boot/dts/xilinx/zynqmp-zcu104-revA.dts          |   1 -
 arch/arm64/boot/dts/xilinx/zynqmp-zcu104-revC.dts          |   1 -
 arch/arm64/boot/dts/xilinx/zynqmp-zcu106-revA.dts          |   1 -
 arch/arm64/boot/dts/xilinx/zynqmp-zcu111-revA.dts          |   1 -
 arch/arm64/boot/dts/xilinx/zynqmp.dtsi                     |   1 -
 26 files changed, 977 insertions(+), 49 deletions(-)
 create mode 100644 arch/arm/boot/dts/xilinx/zynq-alinx-ac7z020.dtsi
 create mode 100644 arch/arm/boot/dts/xilinx/zynq-alinx-ax7z020b.dts
 create mode 100644 arch/arm64/boot/dts/xilinx/zynqmp-alinx-edgeboard-fz3a.dts
 create mode 100644 arch/arm64/boot/dts/xilinx/zynqmp-vhip6-evalboard.dts


-- 
Michal Simek, Ing. (M.Eng), OpenPGP -> KeyID: FE3D1F91
w: www.monstr.eu p: +42-0-721842854
Maintainer of Linux kernel - Xilinx Microblaze
Maintainer of Linux kernel - Xilinx Zynq ARM and ZynqMP ARM64 SoCs
U-Boot custodian - Xilinx Microblaze/Zynq/ZynqMP/Versal SoCs
