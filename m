Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796119798;
	b=1cEgtHbxgAUiaYDgPzPPIonvpPkmvzKJ/wNbBl/Z7Zhq5U0elneU+O5XeEZPBwr4eYH7
	 gY6VgDpeKId9LVijUsW1NzCpAYrqnwtxCzmxFp82nzluzX6kV5weaEa0yJ7tPhbl38Grl
	 bPxqVTSksFt9VliSDWs8FzAV00Rs9LUVXIUSj1NzhPov/KDfOgIg03qAbo2HmEzG+1+5+
	 LVhd86gOOMp7f8IW8e6NxLggMEiOQOwgC2C3FkRg/gbX/jTvcSPX68wuZthE/JhPxdl8V
	 AKrlOdCkTRgJ01Qk6yYdAeG9kK6FDZ2fehps+zFFNhgFnYVM+a+1Mhb4+WaNrCyU/tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119798;
	h=Received:Delivered-To:Received:DMARC-Filter:DKIM-Signature:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+uvc3Zb3sbJMEtaJ+k36+uGr9OQYadlWsKF+MEZ3PuI=;
	b=L/tCRQ2kNAYMsOlSLtJTQAwZs9irfspX048JgH75eKcRph+NoALA3FQeBsk8xU856v4y
	 w8zlq17YsGy1HaoBYaRzt4uj1ipjAUKPH8iljzMD1oRopEHUC0wr4M+uLLB8OhIbJFIlh
	 hzEHcU7UAtlKELLGmZT4M4UN8y9QEigGHg0/KvZgAOEKCS2F4gFVCAmeBQ8fk7zpF8PZ4
	 w8YL/Rg7O4GhIcLs0LGZRtixz95/zFHplrdfINexuEgCHn915wg2tonPJ6zSA9Sk+w2r8
	 Grf32367fEvVITuJKFcLQQyWp0FGZkj1MwD4qlVGyGe67Q4DDaVLJK3t/XixaD1fn+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="G/NwwIPO";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD327606A325
	for <soc@lists.linux.dev>; Tue,  1 Dec 2026 10:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=G/NwwIPO
Received: by smtp.kernel.org (Postfix)
	id 9D9401F00899; Tue,  1 Dec 2026 10:09:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796119798;
	b=VUNiMWkMi8xIb+rexsvV+wc6jlRaoer5p+ZeNLGIIy/abwNs98vZQH0eIniPtYgJUH+8
	 KJfjjKiP9MAAb9ZNJG8olKB94RKNCrG2Q4Pvl1cGbJGyObrj46IJdXa7OiIbnzSRxshX5
	 PZLx1E5SmeefNnObUP/GB40ap9NQHz/q8eNruHh3oQ7SRBQnTVg1481Di7tERHAiKFUKC
	 zETZrV80z62Thpv6UnFCzcRGZXdmiEGM+v71aUS+8CQiogFdZ/IjIihvyTTmmG0JLa5ye
	 hdEfo4voH9k/1VRCeOXmtBrRiX6cKstRd3pY1pEvixtf3GZyDdY67H/BwOUJVLtnmwg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796119798;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+uvc3Zb3sbJMEtaJ+k36+uGr9OQYadlWsKF+MEZ3PuI=;
	b=x+xsnIDS2vpNoyqodAwziJIcFxm2tD1/OOGRqOzwb/pkfkslF6cxq8oM0cWTMjx0CH3T
	 rkhKqkRyFtTrtkM427qC+Nl7c5GYNxWauZkq3Z9s3O10dYzOyyrzkvavNNgciLMEldpOl
	 KG336WhAtmMJvkXLUpQS4pfq7LKgmfvExFKn/a64TDbnrO1C2Lu/vW+VUtQiQndZNyPnr
	 PG73aIYw7UUWkLhMDwI0KpNuCYUgiHHNJ8nkNgHFg9jXXUm5MjuAutrOmk4BqKcSc73zT
	 7LJdmpvCxS9e9pA6HOnqsNODmzmQd5scoTG+4FKTSuI/s1rqIkmjd+q4O1kj0pWrkQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="G/NwwIPO";
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AA0911F00898;
	Tue,  1 Dec 2026 10:09:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=G/NwwIPO
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org AA0911F00898
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=collabora.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796119795;
	bh=OnP87ZS2WJ14F3lYgsk8AmA5N1Ld+XdaxX2CKX2+prI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=G/NwwIPOR+fAceLEGdDNFy5Y0fmcCF1lcO3QCzKb11UEEz5vw2l55gUMLjPNvmDA1
	 9G48/mIetG1qY4K3+GBNKSpJ1n3DrV71RB37N5srvp4KsPJ9ZXm1lcrZ4568ZGyIcR
	 BYrjYFCw+e23ghQP6uj+aQagYZmDRmkVylLbdp1vzHOrG3HI0ianAl7HOXWamsvhms
	 JP8gYqjkyGXz5UsZghR2q6Yc9cSla6qnGH+83uhxeTNt9E4owepKDFV3YKr+EnuLNT
	 ikj9tdKj5LuKg58CdJqi4xdCLShuiybNqGIG6DHgTlqMgauxdsu/SpaE47bfCD+h28
	 NIEQIVx665eQA==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 2237F17E0564;
	Tue, 01 Dec 2026 11:09:55 +0100 (CET)
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: arm-soc <arm@kernel.org>,
	soc <soc@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	matthias.bgg@gmail.com
Subject: [GIT,PULL,2/2] MediaTek SoC driver updates for v7.5
Date: Tue,  1 Dec 2026 11:09:46 +0100
Message-ID: <20261201100951.13041-2-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201100951.13041-1-angelogioacchino.delregno@collabora.com>
References: <20261201100951.13041-1-angelogioacchino.delregno@collabora.com>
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

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mediatek/linux.git tags/mtk-soc-for-v7.5

for you to fetch changes up to 51dba4c52a1f7c242e9ce73187ec69254171d77f:

  mailbox: mtk-cmdq: add mt6572 support (2026-11-17 15:26:32 +0100)

----------------------------------------------------------------
MediaTek SoC driver updates

This adds support for the MediaTek MT6572 SoC's Global Command
Engine (GCE) old ISA and for its Command Queue (CMDQ) Mailbox,
enabling CMDQ functionality used for multimedia IPs, and for
the PMIC Wrapper found on the same SoC.

Moreover, this also fixes a dereference leak in the SVS driver,
and enables multiple outputs on MT8167 devices by fixing the
display path register masks in mmsys.

----------------------------------------------------------------
Coia Prant (1):
      soc: mediatek: SVS: fix device reference leak in svs_add_device_link()

Luca Leonardo Scorcia (1):
      soc: mediatek: mt8167-mmsys: fix errors in multiple-output display paths

Myeonghun Pak (1):
      soc: mediatek: mtk-devapc: release IRQ before unmapping registers

Roman Vivchar (6):
      dt-bindings: soc: mediatek: pwrap: add mt6572
      soc: mediatek: pwrap: use correct log level
      soc: mediatek: pwrap: add mt6572 support
      dt-bindings: mailbox: mediatek,gce-mailbox: add mt6572
      soc: mediatek: cmdq-helper: add legacy GCE ISA support
      mailbox: mtk-cmdq: add mt6572 support

 Documentation/devicetree/bindings/mailbox/mediatek,gce-mailbox.yaml |  1 +
 Documentation/devicetree/bindings/soc/mediatek/mediatek,pwrap.yaml  |  1 +
 drivers/mailbox/mtk-cmdq-mailbox.c                                  | 11 +++++++++
 drivers/soc/mediatek/mt8167-mmsys.h                                 | 32 ++++++++++++++++---------
 drivers/soc/mediatek/mtk-cmdq-helper.c                              | 57 +++++++++++++++++++++++++++++++--------------
 drivers/soc/mediatek/mtk-devapc.c                                   |  3 +++
 drivers/soc/mediatek/mtk-pmic-wrap.c                                | 71 ++++++++++++++++++++++++++++++++++----------------------
 drivers/soc/mediatek/mtk-svs.c                                      | 12 +++++-----
 include/dt-bindings/mailbox/mediatek,mt6572-gce.h                   | 52 +++++++++++++++++++++++++++++++++++++++++
 include/linux/mailbox/mtk-cmdq-mailbox.h                            |  1 +
 10 files changed, 178 insertions(+), 63 deletions(-)
 create mode 100644 include/dt-bindings/mailbox/mediatek,mt6572-gce.h

