Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649083;
	b=nwh3AUfrgrskq/2I7JPYs965tnUCk02OAGwDgWMxk3jk1CUOwJGv2kB0bWTdkWWgk6fk
	 QjHW85SeOhPK468VjdEou/KakcJPt31QdlspnArfCrHbRyX1t7vNeuAafgG/CF1Xo3Hll
	 PLkxFcHROoaIep1PkQnaRBUAXT3P+YcBXUDSDQQYAicUCx0wmAG57pVKi8ZbzzMrNZQHk
	 KyAOLv52yis2+oEJBS71MkbiPwre42MnyEty2Rq9jiqlW3WlO/FUVL88hKG1UdqvLWyx5
	 CWDbYydHM2llN6jUvbvGNjWCTZAtWBxKNy/U2Afm/W3UIdGrzCqcoaLtrNEQQRmORMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649083;
	h=Received:Delivered-To:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jZE/EyZTZEIXbgiOarshPj71QZqmCV72WrOdLdJ6J7M=;
	b=efZhAbSLG7kERbLOQbIm9WuWdXj8cDXmq/7vtNPVFJlDtoNCMAftmrH8poTNL6TP/Wt1
	 KdWT4ejAGHWtVWaAyfyt9XaOAVPFwC7hakttWvSQdYgptyg8oPHJAQILeu7MMgqzf2mZl
	 gAYQgrWBw8f7NYjbnwgHVJyb35fa/zDQaehqUHg9D4wZ/wFjeXN/JND+SIJHFlM91MMw2
	 FwL7GkBDPepUKLNF/HI4XT2YzNuLspjDmSpoB6SBu02jvobiK0r95q13LGgGl/+ge0J8o
	 ZVPOBOZ0mNwME2li9sHeBwyrjRZlKkmh7w3pFgPlRGbHVYd98lv8n+oTHpr30KGIruw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b03FR2Mv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C13B606A321
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 13:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b03FR2Mv
Received: by smtp.kernel.org (Postfix)
	id E52181F00A07; Mon,  7 Dec 2026 13:11:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4577F1F00936;
	Mon,  7 Dec 2026 13:11:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649082;
	bh=jZE/EyZTZEIXbgiOarshPj71QZqmCV72WrOdLdJ6J7M=;
	h=From:To:Cc:Subject:Date;
	b=b03FR2MvJCSTH5ACirNhNMnXjT2WpIOD7UDJe80OpU8tl+VcNMC1DZhxlsrzNq1mO
	 216LiksRHQtqWfUweyUuy2+2uMW25a1MbWiordrNuAZUkI2/C8lJmwiPQEA5ObHxJ2
	 ED8oPC4R6cJgxDIcTtgvLuSPAJQhpCzFz0zWg7P1YVjBppqV1UYiVUhvvetTzeHxxu
	 hv86Zjj0kSvhGDPx6IaiNPT2W2SUWAVjlNWaHoYMlthQARgQ2Fc+TIKcLVL3VstFFq
	 dTfmbBpQzQtqQ5La1wriukJeOGoXn/KvMkVtuQrp6fQKf11TFj24awbtgBMGzeiDrb
	 66YcL4dMRkUAw==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 1/7] dt-bindings: Changes for v7.5-rc1
Date: Mon,  7 Dec 2026 14:11:12 +0100
Message-ID: <20261207131120.1407443-1-thierry.reding@kernel.org>
X-Mailer: git-send-email 2.55.0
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

From: Thierry Reding <thierry.reding@gmail.com>

Hi ARM SoC maintainers,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.5-dt-bindings

for you to fetch changes up to d7f941a094a46f0e1a6da345055d227a2b36d116:

  dt-bindings: firmware: tegra186-bpmp: Add Tegra238 BPMP (2026-11-27 15:18:43 +0100)

Thanks,
Thierry

----------------------------------------------------------------
dt-bindings: Changes for v7.5-rc1

This contains definitions for the compatible string and clock IDs for
the new Tegra238 SoC.

----------------------------------------------------------------
Johnny Liu (1):
      dt-bindings: firmware: tegra186-bpmp: Add Tegra238 BPMP

 .../bindings/firmware/nvidia,tegra186-bpmp.yaml    |   1 +
 include/dt-bindings/clock/nvidia,tegra238.h        | 279 +++++++++++++++++++++
 2 files changed, 280 insertions(+)
 create mode 100644 include/dt-bindings/clock/nvidia,tegra238.h
