Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797000600;
	b=HNDa4ME2WyYhEVFwZiPJSoX4eZo1Nl4UmPQoC5V90Ar4ihq1MzzU0PAAaMdGcqlUcIkT
	 SNrm+qiiAWZGztUL+pU2xSXowGu62lkikYzkAtx2DvGrod8IYFacpmCzRrU8hxfzpb4rh
	 5r6+AmFin2si07pfh+6Gl0Nb/RX1UPKSF1aVXXqa50qli1IyDi2K8T4G+snqVrJuKTHmY
	 nJrLXUsPd2SkMzBHiD0ecWybhdFs2YSVZcFMVm3cmdP/1DBVLNG30TMJIEZvXkBZgWhNe
	 qm2FLxmyzUfaa0SS5cYX/Se+Xt+Wwkq/5Enmne+IOSOOE4DeRNcD0wcKNAMl2FfOzqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000600;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=C6jFydUwVTUKTiqUfWQJIkTDEu/aLv1B3+PZ4IQMuS4=;
	b=L7S7Uqcw/AOPvavQVGXtHze6ch0y7M8X+m2Y6eJ/fB3jRW1z23Ewo8p1ROZy9yOZKxkA
	 P1UktAziTROzI+WFi9K8ZDK6A9n9SMxRybsOdeNVRsLNo9N8EQPShQSsVgoZ3eh96GltT
	 NZHgK0uU8n/5KBQkVuUwj4NGmYibydLogCfafi5oWfkOleOyl0YI5gMgMQrbUTMdNL8gz
	 rjKCB6SOGEGO7eGy6maWsV9OCKb9Bakti9dVyA/Ot7k9vnVcJGYKB0TbczilCCF7ampiS
	 6gEEhrzsnHzZImmbBLutZ5evkVsKy1Wwzi5ERI90ggbZNWbqYao7h7eTyTE7KACPotA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=r7iPsbIq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2DEF606A325
	for <soc@lists.linux.dev>; Fri, 11 Dec 2026 14:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=r7iPsbIq
Received: by smtp.kernel.org (Postfix)
	id BE40D1F01562; Fri, 11 Dec 2026 14:49:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797000599;
	b=g2AyO5/celi9/E1MtU/Q4DDGd2/JSCRHCCt7A9thnQJj+QDA00dld/AS3Qn56hTA7xAx
	 RNx3TKjyOg7laUV5/yut6CckDzLrZ4OXw7tK3Qvhhrjvn70HKm6aOWWFRbMnSrV7cGe0T
	 f+XR7pVWIz6I8RkPe9xMbsxxp0F3m63No5iK+F0pypFN4jyO2k3Ksq48o7tSG0MHC/ZyK
	 1YXC46C+geSkQW/la60dU+zMRjInG/tzxQ/WytYRxCnWeLId7+EmuJdKvHpjrwPab7Z8+
	 y2fUrBvWdmMdFnQ9YPBgNsq6L1X8BbhEpFe1No3CznTdeAJgJFaBhOJM8zce/BNsyEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797000599;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:MIME-Version:Content-Type:
	 X-Last-TLS-Session-Version;
	bh=C6jFydUwVTUKTiqUfWQJIkTDEu/aLv1B3+PZ4IQMuS4=;
	b=B0PbsIWF3XE47v6zQY8QvT7Tibc8w4tPyAnREJUioAsxgMHiZwqKHQigAnVf7HcKCVSy
	 rscpM8VZd1qwEoo0hR7SbmY4p48B+S/Uk24vvbPHz9l5XSum8TjOt77hyzh70xxKJMW7m
	 LKfJP7iX6/MIXar6gh3WqCLehVutTS1antoWKlQWirh3v1tUE+QtYtJl48+RiC1lv+dla
	 cj0COVIu/R1ufzkrEjnhClqYSuEgJq/NtD78uwvRTGZ2OSScfI0dpJUCaI1zcBD3HE/Jh
	 Q5UULlGUM0+1UsgJcZ749gCovS3EcKb0NCMW7YhlVbpE15cJO8s7QFfexiq0zvxXTnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=r7iPsbIq;
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E6E341F01563;
	Fri, 11 Dec 2026 14:49:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=r7iPsbIq
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org E6E341F01563
Authentication-Results: smtp.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 79FEE4E4196E;
	Fri, 11 Dec 2026 14:49:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4D9B760223;
	Fri, 11 Dec 2026 14:49:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 929FC11ED014D;
	Fri, 11 Dec 2026 15:49:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797000592; h=from:subject:date:message-id:to:cc:mime-version:content-type;
	bh=C6jFydUwVTUKTiqUfWQJIkTDEu/aLv1B3+PZ4IQMuS4=;
	b=r7iPsbIqM37cogveFwrUlUUGWSIEh4NJCtBZ/65rRgQtblJsHwGpuq5/15bY5XESWYN/Ib
	9FlyyqFxDj5ThD48vkBDZLf8t08vUWMiBSAOxNH9ysev10aAWQqv7hQCU2kPtAfQboJ2GA
	kpRGgRSrbZl8fVO5sL3CJH3pU2tfSdX4sXdIxCb9T2pVdvQrqbuZGTWY5pPT82YKa8a4ca
	VjTeH8WCCj9VAR2ZVQ6BahXxtpuM1nA+ABhlKMAvjBxny71e/x+dD6xj18c+DohQUZrjrk
	GR3Q6MrtdQUX3U0DR8B0GrUBCpyYIsWdfki3S6dwiQ5op/ejSAtLfcQHJgp1KA==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: Arnd Bergmann <arnd@arndb.de>,  <arm@kernel.org>, soc@kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Sebastian Hesselbarth
 <sebastian.hesselbarth@gmail.com>, <linux-arm-kernel@lists.infradead.org>
Subject: [GIT PULL] ARM: mvebu: dt for v7.5 (#1)
Date: Fri, 11 Dec 2026 15:49:51 +0100
Message-ID: <87cxr73m9c.fsf@BLaptop.bootlin.com>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3

Hi,

Here is the first pull request for dt for mvebu for v7.5.

Gregory

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/gclement/mvebu.git tags/mvebu-dt-7.5-1

for you to fetch changes up to 276cef61eb25ac1a141a751b915049c784ab9764:

  ARM: dts: kirkwood: Rename netxbig LED child nodes to led-* (2026-11-27 16:56:16 +0100)

----------------------------------------------------------------
mvebu dt for 7.5 (part 1)

Various fixes and cleanups for Armada 388 Helios4: board revision GPIO
polarity, GPIO expander interrupt, unconnected EHCI controller, fan
tachometers, microSD write-protect and LED description.

Add the SDIO wifi node quirk on the Armada 385 WRT3200ACM (rango).

Remove a duplicate DS212 compatible from the binding and the DTS.

Rename the netxbig LED child nodes to led-* to match the binding.

----------------------------------------------------------------
Artem Novak (2):
      dt-bindings: arm: marvell: Remove duplicate DS212 compatible
      ARM: dts: kirkwood: Remove duplicate DS212 compatible

Georgi Valkov (1):
      ARM: dts: armada: WRT3200ACM: add marvell,invalid-reg-hint-in-rom

Rosen Penev (6):
      ARM: dts: helios4: fix board revision GPIO polarity
      ARM: dts: helios4: use a level interrupt for the GPIO expander
      ARM: dts: helios4: drop the unconnected EHCI controller
      ARM: dts: helios4: describe the fan tachometer inputs
      ARM: dts: helios4: use disable-wp for the microSD slot
      ARM: dts: helios4: describe LED color and function

Udaya Kiran Challa (1):
      ARM: dts: kirkwood: Rename netxbig LED child nodes to led-*

 .../bindings/arm/marvell/marvell,kirkwood.yaml     |  1 -
 .../boot/dts/marvell/armada-385-linksys-rango.dts  |  9 ++++
 arch/arm/boot/dts/marvell/armada-388-helios4.dts   | 49 ++++++++++++----------
 arch/arm/boot/dts/marvell/kirkwood-ds212.dts       |  2 +-
 arch/arm/boot/dts/marvell/kirkwood-net5big.dts     | 14 +++----
 arch/arm/boot/dts/marvell/kirkwood-netxbig.dtsi    | 14 +++----
 6 files changed, 51 insertions(+), 38 deletions(-)
