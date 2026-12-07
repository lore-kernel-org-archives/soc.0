Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649088;
	b=LOdctGAyEl0ClK/PT8ps2wkSgDr5K5bC5BPIehbEqlKXYvXWdH5phHtDGdNGDFqZDSnZ
	 Aybmalw2m/AOufaorLoCPJ6sOQo8tsmHMUJQZyKm2jlcD3ergD4Dph/Mw7kFQIhjwmSzY
	 NTsZEiEZjbZw6Am3FbwRH/OgW3F7j08i+kd2YaeLH+EQZWNmzj4fF79i+onTm4R8Jzxlu
	 sdnvAiIizbtjs8sYooEWnhBiRiqGjWB6kG5I0OYiGt2AuZGtPCXfXSOukYJPcEjSdZQvk
	 AAybxwZRfmnvE8Vf6HbpEfEjt1EAqag0MLx9lUrwnOtcEJk+dU9lSSWzB4dLM8ISsYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649088;
	h=Received:Delivered-To:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pJu5pbgQPVM/p8xVJ3F7Ywrn/N4Set1KCJ4DGZz7bb4=;
	b=klBGVm8FQO4Gv8iScJNiaSTV1yc+hRvSItN+tmwT8NsScr1khYaacspj9mN8LoKDMcNJ
	 i4MQ8tjAuv4MgYCObd0T5csx6QJA8xE8an2pMBieNg00iKFfo7gyQX9OAlNSXkwqcWbY6
	 AE+Y1jxxeu0hc1ytGmQRDC4XJKmM/HQyq013ZjslHWebJyobG7mLKHAZ5QaWqLbF8U2aP
	 fYaL3Z/vx9jBUfkwdZ13s5LqjkpidsvYgg2Ua69RbCon9Y6i7OFRnjJtnziQPslLR9bb3
	 mIkKVLDp85ScuU4AJZbLiRiWkIFiev5SX7mYsLMzLVw2S+I5AuZP+e2sHizxTQ30JUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xr9wVsyo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87846606A31F
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 13:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xr9wVsyo
Received: by smtp.kernel.org (Postfix)
	id 6974D1F00A14; Mon,  7 Dec 2026 13:11:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC9071F00A13;
	Mon,  7 Dec 2026 13:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649088;
	bh=pJu5pbgQPVM/p8xVJ3F7Ywrn/N4Set1KCJ4DGZz7bb4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xr9wVsyoUl0+IOwJZ0JAHn5qIhZfBkRI85n4PBOd1io5YpQZQUPhHdBBmBIaTFzN1
	 nns6PjSllXidntflDErH6/Mac33+AT4yKAYFKMR6qS0UEQLhsu3/TbEFKeEwKUii9v
	 2TlMFlzOlgaIMcyJLzdtIyE9P9WF/9zDHSwDd3tHqzV3hfGVzviFbmB+iswABQyeEG
	 lLeRSl3xYSXOScEbDTOxAJ5yb5I4bunmxQyUtnOM8GTyuhOx4W/Jj1amZagTQLuwK5
	 tyecKF2Y5IT+P7rbaJmwLNE6PkPJ3P3ZSpVX7kIpOqRkJKO1nGd8wRXYtMPm4TCPlS
	 PHsdkED7m4Fhw==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 3/7] soc/tegra: Changes for v7.5-rc1
Date: Mon,  7 Dec 2026 14:11:14 +0100
Message-ID: <20261207131120.1407443-3-thierry.reding@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207131120.1407443-1-thierry.reding@kernel.org>
References: <20261207131120.1407443-1-thierry.reding@kernel.org>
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

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.5-soc

for you to fetch changes up to 50bb5ba8510230aded2d4b2b327b85aad2b577e3:

  soc/tegra: fuse: Replace chan->device->dev with dmaengine_get_provider_device() (2026-12-07 02:19:11 +0100)

Thanks,
Thierry

----------------------------------------------------------------
soc/tegra: Changes for v7.5-rc1

This contains a couple of minor fixes for the Tegra114 speed values as
well as API updates for DMA engine.

----------------------------------------------------------------
Frank Li (2):
      soc/tegra: fuse: Use dmaengine_desc_set_callback()
      soc/tegra: fuse: Replace chan->device->dev with dmaengine_get_provider_device()

Patrick Fischer (2):
      soc/tegra: fuse: Fix Tegra114 speedo fuse offsets
      soc/tegra: fuse: Store Tegra114 CPU and SoC speedo values

 drivers/soc/tegra/fuse/fuse-tegra20.c    |  5 ++---
 drivers/soc/tegra/fuse/speedo-tegra114.c | 16 ++++++++++++----
 2 files changed, 14 insertions(+), 7 deletions(-)
