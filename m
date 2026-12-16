Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438689;
	b=z9SPE/Z4jOGBQyd1KafiJbtCtSyoAexttLnKPDL6mixQnwJabQmXBXKKDm219ZGuJr0P
	 T843UJ+eLnDbSs8EkrcsTBcDzgfuZsvY/W6zJb0HG3vGAHiaKaB7q0C0uJVeqyzUFAWPJ
	 TgKtABfbqXXYLVv45cJgJc9dM0RleGeDmjCCFWJmwQ+QFVBdtx0KZjfKTcQ5D36fke/dP
	 LLAO7wr5JUwdRRsq0f9bcfHO/mtqhK3+A0lezhGeo8c+pjwAeZUTuroBfeLKLYvktMae2
	 gFNnW52J5KzVxld1zXgSFGsayftwGahC7pjNHQ6bvtuHldTEjILKrWT5HhCBMcUoOyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438689;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 To:Cc;
	bh=5AaVTQd2em5QrgLb1MGkRHfW8enhNBlI5T1Z/qPPu4w=;
	b=f0XUTl9UOO9M5nI1BEQZVRpxW0dq4ixjGBLX+0N6OLxvRMX2WyH5g/1JOhzjgiRMhqe/
	 3gPnSL6axlxdJGEa9145GR18m6/eUJS7BsRKS7BKmghwnvWXPT0EZ/8KXzVp6gGnxWFAq
	 gXkMqXOKWowdKB+1E7WTSedO6P91PxsAQO+UOzRnm/UV+d7RdRHJp3dGEsa2X4MmFnNyb
	 lhVGoV3cdE+CO4If9N0KGP4jmMchwj0NuIwGVRO6RfUxvP0r+aUCOpnrghAddjtRpB9/i
	 OIARj65u/G55jmKzpqZoDEvBgrpmZ2583U6nfVQ6zuSLYpiI1ne2F/pfSiBALZfvojg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e13PkIzL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4775A606A324
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 16:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e13PkIzL
Received: by smtp.kernel.org (Postfix)
	id 35FF61F01565; Wed, 16 Dec 2026 16:31:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D8A61F01562
	for <soc@kernel.org>; Wed, 16 Dec 2026 16:31:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438689;
	bh=5AaVTQd2em5QrgLb1MGkRHfW8enhNBlI5T1Z/qPPu4w=;
	h=Subject:From:Date:To:Cc;
	b=e13PkIzL747vAGtZYwoZe279cWjvU/L4/jsXEHIitfFZ2hX8pnRcqrIIw4t18EpQ9
	 zDyklFanex0/dy/bzfQffPSsxjOQ6J9iajA5JJv4ODnU3MYMmW+hLWFHL4SVQgF2of
	 IXpHzJGdfI+fpV2Zls5K86BWov0er00Rufr0Msa1wgPW4OYgkJquQx52o1RgyP5iNO
	 GfVazrKiN5K7hEUqhf0HfS+3T5cKqc/UUm8oybsnwFGat+Mugl08LYb7hCnHOBclOw
	 HSqHHJT8Ydh946VKo1N8WnIQ86q9hZ5TUJPTxew72fHFdgmFXyf2WWAUP9h6wdW3Vq
	 BztbpcY/dsgRw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E8ABC3808236;
	Wed, 16 Dec 2026 16:31:28 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Patchwork summary for: linux-soc
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179743868777.1764740.6808136763082985183.git-patchwork-summary@kernel.org>
Date: Wed, 16 Dec 2026 16:31:27 +0000
To: soc@kernel.org
Cc: soc@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
soc/soc.git (for-next):

Patch: [GIT,PULL] arm64: realtek: Device tree updates for v7.5
  Submitter: Yu-Chun Lin <eleanor.lin@realtek.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1233772/
  Lore link: https://lore.kernel.org/r/20261207015536.3176338-1-eleanor.lin@realtek.com

Patch: [GIT,PULL] amlogic ARM64 DT updates for v7.5
  Submitter: Neil Armstrong <neil.armstrong@linaro.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1231715/
  Lore link: https://lore.kernel.org/r/f4f3f78c-dadc-45e2-933f-061d5c21b17b@linaro.org

Patch: [GIT,PULL] RISC-V T-HEAD devicetree changes for v7.5
  Submitter: Drew Fustini <fustini@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1231787/
  Lore link: https://lore.kernel.org/r/axKEFpB4qD-ReMkS@thelio

Series: [GIT,PULL,1/3] samsung: drivers for v7.5
  Submitter: Krzysztof Kozlowski <krzk@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1230787/
  Lore link: https://lore.kernel.org/r/20261203152537.145637-4-krzk@kernel.org
    Patches: [GIT,PULL,1/3] samsung: drivers for v7.5
             [GIT,PULL,2/3] arm64: dts: samsung: for v7.5
             [GIT,PULL,3/3] ARM: dts: samsung: for v7.5

Patch: [GIT,PULL] More Qualcomm Arm64 DeviceTree updates for v7.5
  Submitter: Bjorn Andersson <andersson@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1243499/
  Lore link: https://lore.kernel.org/r/20261214222347.1457734-1-andersson@kernel.org

Patch: [GIT,PULL] STM32 DT changes for v7.5#1
  Submitter: Alexandre TORGUE <alexandre.torgue@foss.st.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1232038/
  Lore link: https://lore.kernel.org/r/eb900fd7-d45a-4dd1-9fa7-cf711e4fd1ac@foss.st.com

Patch: [GIT,PULL] amlogic ARM DT updates for v7.5
  Submitter: Neil Armstrong <neil.armstrong@linaro.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1231714/
  Lore link: https://lore.kernel.org/r/c2f3d02f-a10c-4fd9-8045-0a559a2d4c4f@linaro.org

Patch: [GIT,PULL] arm64: dts: imx: updates for v7.5 (part 2)
  Submitter: Frank Li <Frank.Li@oss.nxp.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1232398/
  Lore link: https://lore.kernel.org/r/20261204201617.2057112-1-Frank.Li@oss.nxp.com

Series: [GIT,PULL,1/2] arm64: dts: ti: k3: DT updates for v7.5
  Submitter: Vignesh Raghavendra <vigneshr@ti.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1237887/
  Lore link: https://lore.kernel.org/r/69a38c12-9505-4e6b-a9da-86b993f2b05d@ti.com
    Patches: [GIT,PULL,1/2] arm64: dts: ti: k3: DT updates for v7.5

Patch: [GIT,PULL] ARM: vexpress: Updates for v7.5
  Submitter: Sudeep Holla <sudeep.holla@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1227084/
  Lore link: https://lore.kernel.org/r/20261130155815.2036474-1-sudeep.holla@kernel.org

Patch: [GIT,PULL] ARM: dts: ti/omap updates for v7.5
  Submitter: Kevin Hilman <khilman@baylibre.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1234908/
  Lore link: https://lore.kernel.org/r/7h33s8onn3.fsf@baylibre.com

Patch: [GIT,PULL] Rockchip dts64 changes for 7.5 #3
  Submitter: Heiko Stübner <heiko@sntech.de>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1238706/
  Lore link: https://lore.kernel.org/r/fL9-NARITYGgQ_Oui_-z2g@sntech.de

Patch: [GIT,PULL] Ux500 DTS cleanups for v7.5
  Submitter: Linus Walleij <linusw@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1237651/
  Lore link: https://lore.kernel.org/r/CAD++jLngBhDPkAFb12-VXAQWesX9Yg94Q8wNDwC_RxcgGYL9Mg@mail.gmail.com

Patch: [GIT,PULL] ARM: mvebu: dt64 for v7.5 (#1)
  Submitter: Gregory CLEMENT <gregory.clement@bootlin.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1240080/
  Lore link: https://lore.kernel.org/r/87a4mb3m4j.fsf@BLaptop.bootlin.com

Series: [GIT,PULL,1/7] dt-bindings: Changes for v7.5-rc1
  Submitter: Thierry Reding <thierry.reding@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1234378/
  Lore link: https://lore.kernel.org/r/20261207131120.1407443-1-thierry.reding@kernel.org
    Patches: [GIT,PULL,1/7] dt-bindings: Changes for v7.5-rc1
             [GIT,PULL,5/7] ARM: tegra: Device tree changes for v7.5-rc1
             [GIT,PULL,6/7] arm64: tegra: Changes for v7.5-rc1

Series: [GIT,PULL,1/2] Allwinner driver changes for 7.5
  Submitter: Chen-Yu Tsai <wens@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1238908/
  Lore link: https://lore.kernel.org/r/axroy3xDDCfHJRFT@home.wens.tw
    Patches: [GIT,PULL,1/2] Allwinner driver changes for 7.5
             [GIT,PULL,2/2] Allwinner device tree changes for 7.5

Patch: [GIT,PULL] Rockchip dts32 changes for 7.5
  Submitter: Heiko Stübner <heiko@sntech.de>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1238704/
  Lore link: https://lore.kernel.org/r/Oux4kJLHSvagSi-q1mRfHA@sntech.de

Patch: [GIT,PULL] Rockchip dts64 changes for 7.5 #2
  Submitter: Heiko Stübner <heiko@sntech.de>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1235521/
  Lore link: https://lore.kernel.org/r/xsEQq-QpSdeml0THAvavCQ@sntech.de

Patch: [GIT,PULL] Allwinner device tree changes for 7.5
  Submitter: Chen-Yu Tsai <wens@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1241824/
  Lore link: https://lore.kernel.org/r/ax5oW1ggS9xOpUb0@home.wens.tw

Series: Renesas SoC updates for v7.5 (take two)
  Submitter: Geert Uytterhoeven <geert@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1234530/
  Lore link: https://lore.kernel.org/r/cover.1796654055.git.geert+renesas@glider.be
    Patches: [GIT,PULL,1/2] Renesas driver updates for v7.5
             [GIT,PULL,2/2] Renesas DTS updates for v7.5 (take two)

Patch: [GIT,PULL] RISC-V SpacemiT Devicetrees for v7.5
  Submitter: Yixun Lan <dlan@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1236552/
  Lore link: https://lore.kernel.org/r/20261209050003-KYC7716605@kernel.org

Patch: [GIT,PULL] arm: AMD/Xilinx DT changes for v7.5
  Submitter: Michal Simek <monstr@monstr.eu>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1234557/
  Lore link: https://lore.kernel.org/r/CAHTX3d+b3TLG=UaCNC+UJUHYWKirk6mUmsUbo-DxtocoFy7+qQ@mail.gmail.com

Patch: [GIT,PULL] Apple SoC DTS changes for v7.5
  Submitter: Sven Peter <sven@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1238995/
  Lore link: https://lore.kernel.org/r/20261210195327.44010-1-sven@kernel.org

Patch: [GIT,PULL] More Qualcomm Arm32 DeviceTree fixes for v7.5
  Submitter: Bjorn Andersson <andersson@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1239350/
  Lore link: https://lore.kernel.org/r/20261211040409.829149-1-andersson@kernel.org

Patch: [GIT,PULL] RISC-V Tenstorrent devicetree changes for v7.5
  Submitter: Drew Fustini <fustini@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1230456/
  Lore link: https://lore.kernel.org/r/axFHwSsA1y9iZ_Dy@thelio

Patch: [GIT,PULL] RISC-V Sophgo Devicetrees for v7.5
  Submitter: Chen Wang <chen.wang@linux.dev>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1236447/
  Lore link: https://lore.kernel.org/r/eef5147c-f5e0-4337-aa16-b5a5f58e6e48@linux.dev

Patch: None
  Submitter: Conor Dooley <conor@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1239146/
  Lore link: https://lore.kernel.org/r/20261210-earthy-zookeeper-69b72fb56ad2@spud

Patch: [GIT,PULL] arm: dts: SoCFPGA updates for v7.5
  Submitter: Dinh Nguyen <dinguyen@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1232392/
  Lore link: https://lore.kernel.org/r/20261204200723.3832792-1-dinguyen@kernel.org

Patch: [GIT,PULL] ARM: mvebu: dt for v7.5 (#1)
  Submitter: Gregory CLEMENT <gregory.clement@bootlin.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1240067/
  Lore link: https://lore.kernel.org/r/87cxr73m9c.fsf@BLaptop.bootlin.com


Total patches: 35

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


