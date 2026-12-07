Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648701;
	b=aawdryn/3Nw1XzD/plEhPnaa8S0rE34F9E6UCJII6W2CpEMV8d46U2LjCU3GFbjOey+6
	 pRQX6d3jr9pXmXZ/FLEWNky7EMZXFVKCxsiVfTQYhnOtVN7I52XcLSyrgEvdxwhDJDxOZ
	 ZhYnGAZOkbgAtKfvV+/qeX9D0VbK109Ody9tGMHjH1QqwNJGyrd+ulks5S4xv9OTCmpjq
	 W2P5JhYfCsPY1DCNNuqvZCZBI6NxCmR5PjvMzyEOErY6kfPpc4x2IsXvjy5mCs0zmL5Ak
	 D9dDPC0MsOxo8GVDN5N40ADW72EGodTlV/OLsihvrcohMsJ9WUdNZhpCUV9HyHHr3TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648701;
	h=Received:Delivered-To:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8NpOU2FNY0xY/LEF/4IH91vpLl9Lqd4RsHgPQ+TbS7s=;
	b=ob4R9gStoYH6d68WmKcsetq/uaiHMJzZJp8FT+/91hsbeOS+ottawM4v4rAidH7efZea
	 qHAg1SewtGQiHA8W2ofb9Nx+Jtlh+2NRS3ZfZ1EyCBJuaSEwv6MUssfV/19wiJdwBwAaz
	 HO0yVguzpeduBANSH1zlBhiENsRpU3gudtTT7OTvHdjgAgRNUund8AB4NhvpNpzaT9FIW
	 ctojAy9rhDx4iMAni0lDd+HKDTiiFBqv08Av1ks2dr005dUhsY4dyAkZu8vU75xJvDNjx
	 BvGIGc9ASh50IMvL6FPM55roI/cKrIE2zg4uJ9QYSodRisTvnlEzEq+Hfp6ibCOcd3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkJ3O66X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 817DD606A32F
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 13:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gkJ3O66X
Received: by smtp.kernel.org (Postfix)
	id 438F91F00A11; Mon,  7 Dec 2026 13:05:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C61161F00936;
	Mon,  7 Dec 2026 13:05:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648701;
	bh=8NpOU2FNY0xY/LEF/4IH91vpLl9Lqd4RsHgPQ+TbS7s=;
	h=From:To:Cc:Subject:Date;
	b=gkJ3O66XARSjQR4ugHHMyGYRbSNr9H1+r5GNVhEoySIp7ps35o34HHPum6iBBsAcv
	 KLOX9bCYpYMouyYf/uZPWIz2/Q7pmyYoW2kU9uH3ECawzZk1HyAXrA5ZL5BN1tRY+B
	 o0i6vVOx7VoFIbKyC84QQjHSYqtyzBnbo7NgQ1qWef+5wDslLTAfBdK/rRRHc4EL0g
	 zZlxZmoAK5jK2gvE20PaRFQ42f26rtt3RmHCSId0wmRkMruMpBrkBAGsLmi7HCunyU
	 RexONOExMIl+zUYtebC7Au2ZEitShqn/R72/WrPCw8CBhntpYmQ/rZnHkTyT8w+std
	 UMCfpRchO6Q+A==
From: Thierry Reding <thierry.reding@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jon Hunter <jonathanh@nvidia.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL 1/2] soc/tegra: Fixes for v7.4
Date: Mon,  7 Dec 2026 14:04:55 +0100
Message-ID: <20261207130458.1402943-1-thierry.reding@kernel.org>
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

  git://git.kernel.org/pub/scm/linux/kernel/git/tegra/linux.git tags/tegra-for-7.4-soc-fixes

for you to fetch changes up to c810a7d641c5daea788fd1e6e88cd9ca6d393006:

  soc/tegra: pmc: Fix NULL pointer dereference in powergate debugfs file (2026-12-07 03:02:01 +0100)

Thanks,
Thierry

----------------------------------------------------------------
soc/tegra: Fixes for v7.4

This contains a NULL pointer dereference in the PMC's debugfs and adds
support for nested power domains that are needed to properly boot up the
NVDEC hardware unit on Tegra210.

----------------------------------------------------------------
Artur Kowalski (1):
      soc/tegra: pmc: Fix NULL pointer dereference in powergate debugfs file

Mikko Perttunen (1):
      soc/tegra: pmc: Support nested PMC power domains

 drivers/soc/tegra/pmc.c | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)
