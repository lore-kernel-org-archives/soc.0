Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891405;
	b=4CJGI+fDjmnIMe5SxTgaxlOVPg55G0wNXoFDPboGEZRJkmqeQlY+4zPUZDBJ+G+/J4fm
	 HZsgGCPQAAhQsm+S5a9Humfv4mgye+eXnfVr9Nd5dtV2e14UP+jsk5dXXXbbkA9g60921
	 YFvWM2BtXXGfNIeTom0SQxdg9LEgaBxiyaocAp8Mwmq6g1LvDJiKaqEkmC9C1Kh37ZncV
	 /YfvLd0NQW5ahJspwKDsALhG/3avcEjpDW0R85gS6/aWqeuZA6ZBupXdtTR4K8HW5742L
	 9bU6cpLJ5rWLFOpUI5Dn+nOvPRNyRCJtr0rxjFFhRbxlwgEGipqghIwCXH5NWLT408w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891405;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 To:Cc;
	bh=DJchGeGu9LT2+0kyeO2w30oae5iJ3fzhuIL1Zr7xZtE=;
	b=jIDLWsWFqHb1xUGfflSDZHgYgekidjIACWk7EFl5/z2JpYA8YPNUzHDCBgRtG0z/XkWW
	 TqB4wvwqoceVUQFcgm/1ZnzaoW18BAyc5lbN2Fh2Te+FwIAfTvgV92Z40+Jty08KR62Uf
	 jYglFiIjjD37VjTHLDyChmoY1PJttwai+jAtJuGz+f5WzhJxbawMjAPaS8FxkQ3PbWS32
	 RVancPrtmGwnqZ742lCrdg8IGwbonS1xUqFQ8sWRmfNwEyqhrOJS93J9WbwcoqRhW9zjR
	 5UzoXtCnc8+V6wz7hxDIeXp41WNA3iQfyn0gVeiiZNJJBGTQPSYxfSgnOMDwU/XzEWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2uV3aMB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB76606A33B
	for <soc@lists.linux.dev>; Thu, 10 Dec 2026 08:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2uV3aMB
Received: by smtp.kernel.org (Postfix)
	id 234391F00A12; Thu, 10 Dec 2026 08:30:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C5861F0092B
	for <soc@kernel.org>; Thu, 10 Dec 2026 08:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891405;
	bh=DJchGeGu9LT2+0kyeO2w30oae5iJ3fzhuIL1Zr7xZtE=;
	h=Subject:From:Date:To:Cc;
	b=f2uV3aMB6UeCOAC52wc4w0HzJHll+ms2DGHn26Bx25SBXLCivfcTd7p6oAvie+3V3
	 bTc1Ch40Z1Yn4eV1XC02XCzJRnUnCycX/rmKd3Z6q9uBHSCQvalM5jgSGekovfoIeL
	 1o+1kDalzTYtDEa2AaA/U93gpPzMi+k2A1wBMicMdi8NLI5hPUlVnKWs/t4zjxYpOn
	 7eC0yDCdFc0c9ClYzlBvcnFq5yGFHgrHI4tDJOxnrrWdiDvrcNug6m4E6k5fLFxkjj
	 CQKMVNH9/7zjsaA1+7/bZ8NWt65ZzUlOxNpslzSI/XmCqpatyYKSU0tf3Cj9CaO8uJ
	 8MXQbtJQ7HVWw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D6559380AAE8;
	Thu, 10 Dec 2026 08:30:04 +0000 (UTC)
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
 <179689140339.2920335.5874936212926339588.git-patchwork-summary@kernel.org>
Date: Thu, 10 Dec 2026 08:30:03 +0000
To: soc@kernel.org
Cc: soc@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
soc/soc.git (arm/fixes):

Patch: Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64 platforms"
  Submitter: James Clark <jjc@jclark.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1229329/
  Lore link: https://lore.kernel.org/r/20261202103853.3885406-1-jjc@jclark.com

Patch: [GIT,PULL] arm64: dts: ti: K3 fixes for v7.4
  Submitter: Raghavendra, Vignesh <vigneshr@ti.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1228968/
  Lore link: https://lore.kernel.org/r/54c6b224-640c-41b5-9be1-d082948c13ac@ti.com


Total patches: 2

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


