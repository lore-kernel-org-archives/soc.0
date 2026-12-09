Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834770;
	b=rcpKdFvF+vjNH7dihvcSo5d2eMAKX1naC6J2ZN1pxSG/wiNiDdSkSdA71PIzEbtmMewX
	 TvbOkx81AGdGJp7pBkZ8ZMDteFdEcxY0EZ/hjjnmFHnXymtkudOO8O84L1X24fXIz5kB9
	 1Oo0Sqk3qf6s9+e6Sm+UKDF1+ubZj1oYfI4VU1jknHr5lJnZ0U5qKFE8wE1Q5J/eD+hhB
	 lXHGaM5kvMxuSJcXpoNJ8mXO9ujhmJ0qS21kjjoYrM8bIOsSZQ/mElRIcGz5rVvugJIwU
	 509HLeuqNKt4TuhWWtmpdvkNP3Utli6WO/Cj+Ej7hXKMQqWoh+5P67GzCzEY+wLZo9Q==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834770;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=x7OQ34HO7ruewE4jkwuulageSbJrUe/bkORqotuZl0I=;
	b=0F/wT0Fe97yP5oeoQLzxAV5PrGd+8+8rUboXOe+BeQPFNOf2Y/POdnVb6kyBwQD9uEMf
	 gDT9aOHE38zxAV8akFX2IpafMZRjNwmyvKTwO5OZ1u1AWZifUPYg8DBR8PMeTGVj+nzMl
	 Oa+eGrkcX9W3TF2mFL6mYLpRk06/rPyy0Wqf8CE4trvrz61MskgA5yWhRi6uLLL1V65yn
	 kDaeGWir5k7iJRctGdaVasDP7xvK/1OqFnD4M6TOSiCm+2CKxZBjMXkBZZd2ATtOMobpu
	 KDxTFyjSkMbv+yZhfKI6MYzmtn9Z6a9ETOrT8+06WcxvYGgj9CCXrLNPT6r00Fp2e4w==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=AI4WDMYg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3750F606A31D
	for <soc@lists.linux.dev>; Wed,  9 Dec 2026 16:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=AI4WDMYg
Received: by smtp.kernel.org (Postfix)
	id D85261F00A04; Wed,  9 Dec 2026 16:46:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1796834769;
	b=lAI3kBCEcp+1t7js+jNx+GYNzX9gJEIrJW5JMeJCPAy2+q3QMy0yLS4sgwZXKoNC0h6e
	 vXB0b1aMPPf+XaXZSNWSW4lgHKW52+BBBEMfT0SWQkZqBrnzg65v39UWJ32HTxFb+R1XI
	 izfzrrYh0DD5xFVHS6S6FwCzbDsp6RCqKnm6G6xtSm+wWUARxc1+yQCSThFkOK+NBrzDi
	 Zw9VTGQcD7dcX7ArXEekAjovA55HiayPZLl2dBrMZd7k+p6Ldj0pNeLCrX4qT7EJLMd2t
	 mbjQZEYz9a3fUTEL+pE5ii8MIFS1dp5DcGTLd0WOC0fXfiDwXrBl3Ny5JIY5DhgUDlg==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796834769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=x7OQ34HO7ruewE4jkwuulageSbJrUe/bkORqotuZl0I=;
	b=rUPf/AIjcHi7tOwWygy7XwAPoxgDHkNkcjSzAZdQUlDlZfzfARvc88gGdeMi97qtPwCc
	 hK080qe/sWNUPODlbptK++t9HV4oBT/ysCHHndm9fvZfMzKwhMPB+p8rmTBFw8/EzZ8by
	 hVWqUQV9iLN1MffC7zCa0fYk2ZEa3f8ka/nltwb1S9+0no2c61Y9KsBAhjDoCHqoqPNkP
	 494ROc9RhtFr7gS3QCm+eDWAbV91Ltuhcbl/WIk4owekw1p6PF3jZFcDEY64OWCsntTD/
	 9eFKOymC9peU7OUCzGsDDANutUd5X9n4GffXRLxEEZVAjAnVjdDALgcz/448DzIZRGA==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=AI4WDMYg;
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 847F41F0092B
	for <soc@kernel.org>; Wed,  9 Dec 2026 16:46:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=AI4WDMYg
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 847F41F0092B
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 43694202155;
	Wed, 09 Dec 2026 17:46:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796834762;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=x7OQ34HO7ruewE4jkwuulageSbJrUe/bkORqotuZl0I=;
	b=AI4WDMYgEjyIlvH96T5PrMlPTrZpmKuapHzVvGZomw+NMHPcyZ9UNCvQuKwlynyX6/50zu
	iF0GR47DkDHCfextQWVQK/Fs0geBYNOceyUF+ZMWkFlN1i9M9CwM88+9G1wzgK2Ph+QIWJ
	3jYwghxOIcrWpe4RbzVl2CNYwTZTKQM8bzlZH9eotgrqioGpf/N0ExtlHfYBdinleYcTU/
	d86fnhvTriHl27PicgiirfmZyYrnmCiJa6eMPjNIoiKEZ9PyNZ0HykAGDdd85kw9BqTQlE
	bAOizzqrGmG8vqYkAwCeBVtnOKlpUub5z18kLdyYfeFyGcwrmElxHY8lmi1kPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796834762;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=x7OQ34HO7ruewE4jkwuulageSbJrUe/bkORqotuZl0I=;
	b=EnFfHegMa8Rd2enQoYBNz0Ig4CKTJRVjymi0N5nLO050iDO1v0ilU4kBJgZn3Jhvsu66k7
	n4uOtnQO+ebLT7BCjFxPbZSnAebsTiop9/ilXrwdx5vBYZ4im/LM6HMQHroOXi4qXHdh+2
	8f3HQhUoe8U4Ul447lMR+LefEQnAi0xKSZ6Rsm/IGxJtvGSfAAzpL9xPDSPW5JqGRTeEYT
	Mx4DJcGBPab0Uena2AljfBCn1+0Tp1tntLllXbHCSTkSgTLW7mYSRKZRylUtrFiadHEwS9
	dwXaKWSTnT/SpC0LVodQgynAEEZMwqyysWq84Nm5pR1RYIkwSDt9OhKzuMiXPw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796834762; a=rsa-sha256;
	cv=none;
	b=QSA8JTjLVe4O6FWmh0KdlkREsMiIfUeTZbQzq2iGgymiaMHTYU+QSnMXRZ9npBJhB/vaa+
	oMSs3M3YZvICSFR1a6s4x4LAI+obERkm5riVgbkzshYlGv0OGf+H6BkPj26hVfyL/U/ZwD
	HeFaUQeUFucbFadtWfsSGZWO5did/pCMm5deK4OvKWsBQfDoM1Vd7jQHqX6mZ0cta+sQ7l
	L6yTzhdn0JzsJ6H/JiMw8Fxb2blB+uIyxup/QjvM1q7UAxNl6VVRuKTXmg6h1ee+Ja2twN
	JLh9x4+Dgns7xusl+fFi2sz0Z+plAwi3Sej9+tb0V9ToLKbkI5oUzb+OENW5hw==
Received: from dude05.red.stw.pengutronix.de ([2a0a:edc0:0:1101:1d::54])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <p.zabel@pengutronix.de>)
	id 1xbKnq-0006PV-0c;
	Wed, 09 Dec 2026 17:46:02 +0100
From: Philipp Zabel <p.zabel@pengutronix.de>
To: soc@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	kernel@pengutronix.de,
	Philipp Zabel <p.zabel@pengutronix.de>
Subject: [GIT PULL] Reset controller updates for v7.5
Date: Wed,  9 Dec 2026 17:45:51 +0100
Message-ID: <20261209164557.373207-1-p.zabel@pengutronix.de>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dear arm-soc maintainers,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/pza/linux.git tags/reset-for-v7.5

for you to fetch changes up to b2098946f4c319abf6ddbb5dea434f94cf040961:

  reset: imx8mp-audiomix: select REGMAP_MMIO (2026-12-09 17:08:42 +0100)

----------------------------------------------------------------
Reset controller updates for v7.5

* Serialize concurrent operations on shared GPIO resets to make sure API
  promises are upheld.
* Fix acquisition race for exclusive reset controls.
* Add RZ/G3L support to the rzg2l-usbphy-ctrl and
  renesas-usb-vbus-regulator drivers.
* Add Apple SoC CIO reset controller driver.
* Add suspend/resume support to the rzv2h-usb2phy driver.
* Add KUnit test cases for the reset controller framework.
* Add Realtek RTD1625 reset controller driver.
* Add ZTE zx297520v3 reset controller driver.
* Add POWER_SEQUENCING dependency to the rzg2l-usbphy-ctrl driver.
* Select REGMAP_MMIO for the reset-eic7700 and reset-imx8mp-audiomix
  drivers.

----------------------------------------------------------------
Alvin Šipraga (1):
      reset: fix racy acquisition of exclusive reset controls

Arnd Bergmann (1):
      reset: rzg2l-usbphy-ctrl: add power sequencing dependency

Biju Das (5):
      regulator: renesas-usb-vbus-regulator: Rename platform device to rzg2l-vbus-regulator
      dt-bindings: reset: renesas,rzg2l-usbphy-ctrl: Document RZ/G3L support
      reset: rzg2l-usbphy-ctrl: Introduce info struct for match data
      reset: rzg2l-usbphy-ctrl: Add RZ/G3L support
      regulator: renesas-usb-vbus-regulator: Add RZ/G3L VBUS regulator support

Cheng-Yu Lee (3):
      dt-bindings: reset: Add Realtek RTD1625 reset IDs
      reset: Add Realtek basic reset support
      reset: realtek: Add RTD1625 reset controller driver

Geert Uytterhoeven (1):
      reset: rzg2l-usbphy-ctrl: Permit disabling POWER_SEQUENCING again

Pengpeng Hou (2):
      reset: eswin: eic7700: select REGMAP_MMIO
      reset: imx8mp-audiomix: select REGMAP_MMIO

Rob Herring (Arm) (1):
      dt-bindings: reset: Remove orphan bt1-ccu.h

Shengjiu Wang (2):
      reset: core: Serialize concurrent deassert/reset of shared resets
      reset: gpio: Set can_sleep for the shared reset serialization

Stefan Dösinger (1):
      reset: zte: Add a zx297520v3 reset driver

Sven Peter (2):
      dt-bindings: reset: Add Apple SoC CIO reset
      reset: Add Apple SoC CIO reset driver

Tommaso Merciai (1):
      reset: rzv2h-usb2phy: Add suspend/resume support

Tzung-Bi Shih (1):
      reset: Add KUnit test cases

 .../devicetree/bindings/arm/apple/apple,pmgr.yaml  |  12 +
 .../bindings/reset/apple,t8103-cio-reset.yaml      |  61 ++++
 .../bindings/reset/renesas,rzg2l-usbphy-ctrl.yaml  |  41 ++-
 MAINTAINERS                                        |   9 +
 drivers/regulator/renesas-usb-vbus-regulator.c     |  75 ++++-
 drivers/reset/Kconfig                              |  32 ++
 drivers/reset/Makefile                             |   5 +
 drivers/reset/core-test.c                          | 365 +++++++++++++++++++++
 drivers/reset/core.c                               | 241 ++++++++------
 drivers/reset/realtek/Kconfig                      |  19 ++
 drivers/reset/realtek/Makefile                     |   3 +
 drivers/reset/realtek/reset-rtd1625.c              | 262 +++++++++++++++
 drivers/reset/realtek/reset-rtk-common.c           |  73 +++++
 drivers/reset/realtek/reset-rtk-common.h           |  29 ++
 drivers/reset/reset-apple-cio.c                    | 200 +++++++++++
 drivers/reset/reset-gpio.c                         |   1 +
 drivers/reset/reset-rzg2l-usbphy-ctrl.c            |  92 +++++-
 drivers/reset/reset-rzv2h-usb2phy.c                |  61 +++-
 drivers/reset/reset-zte-zx297520v3.c               | 237 +++++++++++++
 include/dt-bindings/reset/bt1-ccu.h                |  34 --
 include/dt-bindings/reset/realtek,rtd1625.h        | 171 ++++++++++
 include/linux/reset-controller.h                   |   4 +
 22 files changed, 1877 insertions(+), 150 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/reset/apple,t8103-cio-reset.yaml
 create mode 100644 drivers/reset/core-test.c
 create mode 100644 drivers/reset/realtek/Kconfig
 create mode 100644 drivers/reset/realtek/Makefile
 create mode 100644 drivers/reset/realtek/reset-rtd1625.c
 create mode 100644 drivers/reset/realtek/reset-rtk-common.c
 create mode 100644 drivers/reset/realtek/reset-rtk-common.h
 create mode 100644 drivers/reset/reset-apple-cio.c
 create mode 100644 drivers/reset/reset-zte-zx297520v3.c
 delete mode 100644 include/dt-bindings/reset/bt1-ccu.h
 create mode 100644 include/dt-bindings/reset/realtek,rtd1625.h
