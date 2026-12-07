Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796658167;
	b=dAbCq0DqjtmSIhb7MD9rNPrPXoyvuDdkpcODWWrO/7/l2gqYwijsxzyGC8AWJNULWM1o
	 uUETbLxUHFaCC8aq7Gb15omonUQVRUlZXg8oxJRbMWqkm+prXc5Xg1BmKHzz66pF7/1b0
	 CRcuiUsuB7DTGcIg8ch2R9lKGzeTF7Gg3K9VRYdGnuDZzl6NvRuew9nvuSmV5dr+ZCqYZ
	 87HaQu4hl/mYciP35qjcVQHbMweDtPHSEJxd2pCHdWdl+uYjHjJZbwa0FygBGR1yq3KGd
	 et1ewAJhGK8BixnjukuFBKTEzbNid+WMK8DmZ74EqbAdf+E6Q5flSkx9mAH2rDAvDSg==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658167;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=yfizhzj2mpjmDE+/qGb46VDhZVRKrCoQc8o8UwsJtm8=;
	b=RRZ8kjQ2pgPqyhyiPLshNUgjcaFhwY2QbV0pgWXeNfv/2q2x0KPQJon1BNGjm3JCFwdD
	 fPwGUY8wSNxxDE9z9AO7QBxPbwcceejfiE7gQV3lty/sSskFvyQnjZezTfuCcz4hFPHj4
	 +USVDtBYj+CSbrydlBUljqt32qjnmPkZjPrGI6lf6Ow2vaNWJF/Zq5i5Vla1VXacaLfVU
	 tYqcbi8Hn9xWzXD19h+FM5/N2QX4+oyW5MpjIMfLjKHzqGRhQLEQWwAiBT5Hyun/TSqC2
	 yhNJR9Ri8P6D3M6t65UH/p+z75vO4DWNMjDVhhSgwyXLOiNfBMJXRXq+FOmPFzlWRFA==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dkim=pass header.d=monstr-eu.20260707.gappssmtp.com header.i=@monstr-eu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H2KkLIOV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828BA606A31D
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 15:42:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=monstr-eu.20260707.gappssmtp.com header.i=@monstr-eu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H2KkLIOV
Received: by smtp.kernel.org (Postfix)
	id 2B8C21F00A07; Mon,  7 Dec 2026 15:42:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1796658167;
	b=e/V49xIW2aZqsGdZt2vcFZzt3iiYAkki1WT2fVCRMpZN/8jMywnSpmLDiT9F7ZZ6c0AS
	 anWPOMVTOIbuvRoGrq6UY7NYBfdgkkhIH1si1KVSdEEJ7uWwKTpENsUEnUrGY5CkVnJ/g
	 nqdPLFWKAYycwpz6ngUvw+PfRXhOkJayengb+aoCIuplSVQyZ1yhv86sBfP3kL/IvT9rK
	 aYelCViZDMbQakFOMHMpNS/FwugGKaxKtyYj0rIFAmxUqL68ehmf//eTrfu57rp0/Uo/A
	 UATnVcLDbzGJZ0sbYkiz0Heo6S5W3FO+eaCU3U6ddH4IcNFTfLpeIo7aVapAcTtmZVg==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796658167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=yfizhzj2mpjmDE+/qGb46VDhZVRKrCoQc8o8UwsJtm8=;
	b=wE8v3BcfGzbb6/y8SujfFnf7lAOs6ugITBl5o+5MGe6YHQOwspdnX6eFnDGQJ7GSlNer
	 nPertUGH6pD1aderMopTIbjkzGuYcIm3bjALQpPmvRfl+n153yvkIIrk1tL7IaqC3Poim
	 +Ycacg6kLkas2I5SCRwKsxU0lEQC7FhpCXFjMSXSBWoAXCJcNqqZHytZneFkgvNZYWP59
	 ouyx/SfKIOB9WlA7hH7CKQLVD5UIjw1KIckPqT0+/A1Volbah09CYiJ9v17qkzI3Enl0k
	 MnQ3A4m+xF0QS03M6DZn3/CfG/EDI2qtRhfC4kkK9/ZmZ/FgAULzs0QdRTaiV1q1mLw==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=monstr-eu.20260707.gappssmtp.com header.i=@monstr-eu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H2KkLIOV;
	dmarc=none header.from=monstr.eu;
	spf=none smtp.mailfrom=monstr.eu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8939A1F00A14
	for <soc@kernel.org>; Mon,  7 Dec 2026 15:42:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=monstr-eu.20260707.gappssmtp.com header.i=@monstr-eu.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H2KkLIOV
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 8939A1F00A14
Authentication-Results: smtp.kernel.org; dmarc=none (p=none dis=none) header.from=monstr.eu
Authentication-Results: smtp.kernel.org; spf=none smtp.mailfrom=monstr.eu
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67db3a48dc6so3144603d50.3
        for <soc@kernel.org>; Mon, 07 Dec 2026 07:42:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796658164; cv=none;
        d=google.com; s=arc-20260327;
        b=FoMdHjBdye3aY1v9M5HG5d63haHPpnr+4sAJNYvYbMbjL9ikVTIqIWVxzE5oYZsZ06
         uK46hyg/Phg16NXc4wJy83ysta6VGjSnky+PcE7a8+QQ1lx2cQi5XEqZ3pyFfhclpCNE
         thHlBVGO8tOuj9MTq6haGHpOiIfiDtAq/FVYd/BjMXTG8JOES6UAbQbmkazn9bAPKfKR
         p7l5JbLyuuZA7Tk/uCdqRB+SVwkb6ToLQlJq98vhM0czmqZAyzPTozqm+Kh+4LNJTLIC
         2udGkokto+JgH+iJz5mRjXoyfR5a4ROTvj0Mie8k7lpPNGTtnnrBWink8EE/pytheoyr
         rzVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=yfizhzj2mpjmDE+/qGb46VDhZVRKrCoQc8o8UwsJtm8=;
        fh=USfxQ7v9YbbgbzUCK5rgK5xnF5L0usnYcuhWnAGI6mY=;
        b=sODVO8UZao+cADAyB8TMv66cY0YRWU+RWm4WDZaoDKUDjmas/RPWjHwhCctQkomLTr
         bWgqmZg2576MV/4XoK5L9IEdRnkGINOPQL1hrARf9yk8GynEQEf5Zct13hX91XgM372M
         JtfSkKZ9rkYn0bv8DH7nMjFaKKQSqq33Vlv6DcPiAOv2WssK4rOH/2h96RC1KGYHaeZ5
         c1tApin0qPdEdSXW8agiIx15kquyfxgDJEKXFgdEJyVnQJwWB9vygKCc6f3cpSELfdwa
         t9zwOfVF1telZbOmQ20Orl+PmpstF7c2qhjC6QOTrfYCUDQ/IghcDxzgZYGehO+JItG9
         AuFA==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=monstr-eu.20260707.gappssmtp.com; s=20260707; t=1796658164; x=1797262964; darn=kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yfizhzj2mpjmDE+/qGb46VDhZVRKrCoQc8o8UwsJtm8=;
        b=H2KkLIOVo3D/TdjsKj9XSpLLl/xzmLuwo4RyIDepL5VPdzxQV2E+k1MUodIQuxabdx
         +yfnNvbuo+5CBI99cTAPIAIZLEJRG0wQOH120V/tRfBjxCwWsXZHVlPdAXPCB2Aelqe7
         cvQaZVSPCznZhkuZqk9k6Wmh8s7enmWedKeILEYCiHWOR5RmRdEdTvilnGB8B2JnodeK
         erj/XaMNVrBlz+xrWfTFdULZ758yBLVheDk//VpEPGvTz+5/fSy2vEtR92+xdDbWJZMU
         QiNhoiZDbUrsm8yT0L/aSvm8te+olCihvAE2A8KKb+ytNycIeBxwwWVLALoSAkM/IRg+
         ZO0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658164; x=1797262964;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yfizhzj2mpjmDE+/qGb46VDhZVRKrCoQc8o8UwsJtm8=;
        b=rQvBHUTRCdsIlVNxpFlDZX8qvmSA/squBV7KUcLZPO/EglcFWpULZ0NnsHVgQChbAw
         OKT1MB6eUXL4GSEnLa/bGunwiv8DHiqA8i0qG9bsLR8g/qK3CvBO7OtYpwG0+8Trafdh
         rCG74z0l2Trt6xqXbfbNbGeIBdAn33ZsxiQRWK66w0YLDCc+xKSb3khurDOrtNmRoNL1
         KoEc47TbwaZ4Ospu34ivUDMK/SylzNt0M+KlgH7UZkumHMmCfI+yL0GMeCts/UTg0MJR
         NP778nT5kKkOxOnEb+G9c3lw8l3y685ww9l6rOb6GhR+jPZwMfDRisT8GIsL0vBO+qJm
         JTAA==
X-Gm-Message-State: AB4q+uHi1tTeqttUA+XTlhFc5kODfwvkMXvxg3vRfQCIxXFofckpFSlm
	yWTAAjjlPDspGT5lD+2XBDjxJkNyxTVo65bQXdWSnpYK4Oxn0cd0xqvviP4XG2Jy4BW+jH78wig
	X9riY4DRfD/uzJCxzWW/4nt1f++TwBpI0V0nUnYNJZc6wYSAhzSWwa8dJJLE=
X-Gm-Gg: AZFdTZfwBHUF+33+fqTu7aQtfUPTQwFi7zWu2YZG2PLrvLc8hQcBQ8PLISPyOIrHd22
	340T+DMSeBtNh6v4UF2oFA0T/IqSN95usrQiWqiDaRlU1gIwPLwWYpk9DTTyYY48jNjnQ9XRq9W
	WFeFapLawNc6MDqomZOsLL/O6C6+URs1v4jw0UkXQRY8Vp5QXRyn4MpMOETO/gHlcHamPNeG6c5
	xTEC5j0izogen1nT9idgzLazWJEM287FeDfGRV9noYHDFj7PmF1uokXfaSUDpRzP/ryc/DNcWXy
	M5NuI7//zMG7RVvM596nZB7fQ/PjbMunSj33bgiq3riuzzuG8VTkcmsUcLYFrnM1Ftw2DycXLoR
	MJUQ+24xV7C+bDv8h+OLvlArCLeBEFUfbPzsaQfWhkaF9mM4K+AFqQcUwiCKmjjORrAeMAcX5co
	+FjpJy4me81w3QggK56hKf0BNRohPleA==
X-Received: by 2002:a05:690e:480c:b0:67d:d775:3321 with SMTP id
 956f58d0204a3-67f7247c9aemr2182963d50.135.1796658164056; Mon, 07 Dec 2026
 07:42:44 -0800 (PST)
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
Date: Mon, 7 Dec 2026 16:42:32 +0100
X-Gm-Features: Aa3M54rSCkzVQr_cy2f2ElNQz56HUi6_xx58anjGkExZl9D2KYxvARzWluc5Auo
Message-ID: <CAHTX3dJ=XT=G50wTq2J8HW4nXUS2SyRmSVApPxw0QfSuLy+SRQ@mail.gmail.com>
Subject: [GIT PULL] arm64: AMD/Xilinx SOC changes for v7.5
To: SoC Team <soc@kernel.org>, linux-arm <linux-arm-kernel@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"

Hi,

please pull these patches to your tree. The main part is to divide the
firmware interface
into small pieces for easier maintenance.

Thanks,
Michal

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://github.com/Xilinx/linux-xlnx.git tags/zynqmp-soc-for-7.5

for you to fetch changes up to bafc431c518cfb180906c53c12558bac700c67dd:

  drivers: firmware: xilinx: Split PM EEMI and core APIs in firmware
(2026-12-01 16:31:16 +0100)

----------------------------------------------------------------
arm64: Xilinx SOC changes for 7.5

firmware:
- Cleanups and debugfs fixes
- Split ZynqMP firmware driver into modular components
- Extend UFS MAINTAINERS entry with firmware part

----------------------------------------------------------------
Jay Buddhabhatti (5):
      firmware: xilinx: Request pre-allocated peripheral nodes after
bulk release
      firmware: xilinx: Change debugfs pm_api_ret size to PAYLOAD_ARG_CNT
      firmware: xilinx: Bound debugfs clock name formatting
      MAINTAINERS: Add AMD Versal2 UFS firmware files
      drivers: firmware: xilinx: Localize firmware version caches

Michal Simek (4):
      firmware: xilinx: Use late_initcall for pm_init_finalize
      firmware: xilinx: Call va_start after pm feature check
      firmware: xilinx: Add comments about number of arguments
      firmware: xilinx: Call pm sysfs out of dev_groups

Ronak Jain (4):
      drivers: firmware: xilinx: Relocate PDI library APIs to new file
      drivers: firmware: xilinx: Relocate FPGA library APIs to new file
      drivers: firmware: xilinx: Relocate NVM library APIs to new file
      drivers: firmware: xilinx: Split PM EEMI and core APIs in firmware

 MAINTAINERS                                       |  30 +
 drivers/firmware/xilinx/Makefile                  |   4 +-
 drivers/firmware/xilinx/zynqmp-core.c             | 797 +++++++++++++++++
 drivers/firmware/xilinx/zynqmp-debug.c            |  13 +-
 drivers/firmware/xilinx/zynqmp-debug.h            |  20 +
 drivers/firmware/xilinx/zynqmp-fpga.c             |  89 ++
 drivers/firmware/xilinx/zynqmp-nvm.c              |  35 +
 drivers/firmware/xilinx/zynqmp-pdi.c              |  27 +
 drivers/firmware/xilinx/{zynqmp.c => zynqmp-pm.c} | 894 +-------------------
 include/linux/firmware/xlnx-zynqmp-fpga.h         |  55 ++
 include/linux/firmware/xlnx-zynqmp-nvm.h          |  28 +
 include/linux/firmware/xlnx-zynqmp-pdi.h          |  34 +
 include/linux/firmware/xlnx-zynqmp.h              |  55 +-
 13 files changed, 1153 insertions(+), 928 deletions(-)
 create mode 100644 drivers/firmware/xilinx/zynqmp-core.c
 create mode 100644 drivers/firmware/xilinx/zynqmp-fpga.c
 create mode 100644 drivers/firmware/xilinx/zynqmp-nvm.c
 create mode 100644 drivers/firmware/xilinx/zynqmp-pdi.c
 rename drivers/firmware/xilinx/{zynqmp.c => zynqmp-pm.c} (64%)
 create mode 100644 include/linux/firmware/xlnx-zynqmp-fpga.h
 create mode 100644 include/linux/firmware/xlnx-zynqmp-nvm.h
 create mode 100644 include/linux/firmware/xlnx-zynqmp-pdi.h


-- 
Michal Simek, Ing. (M.Eng), OpenPGP -> KeyID: FE3D1F91
w: www.monstr.eu p: +42-0-721842854
Maintainer of Linux kernel - Xilinx Microblaze
Maintainer of Linux kernel - Xilinx Zynq ARM and ZynqMP ARM64 SoCs
U-Boot custodian - Xilinx Microblaze/Zynq/ZynqMP/Versal SoCs
