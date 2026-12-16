Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430808;
	b=PtkVrlnR0JJ0/yLtmmR9F3Vg4hpssAmPwBiLn9rZ0i5GnFQjz1etk7E1YpmA6E5E3KKe
	 8rba9FHmag1nbrXF71rfe9CP/2XDAbXhSeZJPLxTvp8i2M7hlePl8+q2qch16/lqNXG2f
	 kYDGA9LknCd/JxC8Q5gI3J24vvpZjuuwjJPeCV2Uk8keKEwE5u95C3CdqagNyWkjLDKyI
	 4VdRzmaxgVdcxxEl+YVaa5wKwcJ4TZ6fDzCwBXBia55yq/xvoyuoWtq1mXUgCYHFcsD7V
	 qjWnxK/4fOt0SR7Vpaagqcl6ZGTLvSYkZyYRzBms7a6eL4sdyaerEi6+8RwLX/OJf1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430808;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 To:Cc;
	bh=tiZalpazIYKrv7IovN5URKTpKfKdb0XRAUjLxPiGlc4=;
	b=bssPiyitJzNfM+Tza/aXO2/fOtzN823z8mRIsENUPjEzbPsv8A1NI6Y3JTgNSLvonczy
	 BjmYYDHqqDwJOXxLwpkHYMRyuVSD8FtPw8ySZJ7ORk5rYL7xIeO1uRZWpRLvHAZbg8nXl
	 RFn4qTR4grE4PjWs7jHS6P55Jd3zoe9ThAimUKCrkBGrTdmkown96szTQ1bbkFnpnwo1p
	 fpGWur/OvpCvfT+LfumRrPyTfxIeMYbIl+Xu1FxXRQLG9aU26yjwdH3enWP1J4y1J7wDv
	 6WKXwSWIsvlIEHhsyf/HU3tMh9MZNym2+VqCDQCjWWqrPq/4DFnLZiK9zNYvy4SkI1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkTb7Nni;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A47606A31D
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 14:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkTb7Nni
Received: by smtp.kernel.org (Postfix)
	id A505E1F0156A; Wed, 16 Dec 2026 14:20:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EF371F01569
	for <soc@kernel.org>; Wed, 16 Dec 2026 14:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430808;
	bh=tiZalpazIYKrv7IovN5URKTpKfKdb0XRAUjLxPiGlc4=;
	h=Subject:From:Date:To:Cc;
	b=IkTb7Nni+GM2dktOeI6xN9iYx5jCdkC5XpGdUMiHiJ71Y6qmLADbaqV1iIPudoj92
	 suOf60KnPsnq7x3DP3B3LkBnVkcI3ZebGMV9B5zW+742WvGevruPQUeJQvbn+A+8ds
	 5x5kNiG2AdwONgXahMm9v9IAQ0dQFxsroVwEX/OPjNsNqDLWhfXTSZ0jJpo51PMCQJ
	 +A3SRia3D+KtthW3ecFonJgEuV2B7z2G7uz+aBT+hmEkX8C9dqMyugrm2+9NGbEvT2
	 UDSB3NXlpbtbAk5LtgPBsBYgo4rH9kiy7a7ZB3ga3zD1nqPpV185AQVxgJSYTyADDp
	 ihdcZ9wo08ulA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 8390E392EE0D;
	Wed, 16 Dec 2026 14:20:08 +0000 (UTC)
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
 <179743080728.1194160.1016233566027439102.git-patchwork-summary@kernel.org>
Date: Wed, 16 Dec 2026 14:20:07 +0000
To: soc@kernel.org
Cc: soc@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
soc/soc.git (for-next):

Patch: [GIT,PULL] ARM: mvebu: fixes for v7.4 (#1)
  Submitter: Gregory CLEMENT <gregory.clement@bootlin.com>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1240066/
  Lore link: https://lore.kernel.org/r/87fqw33mfl.fsf@BLaptop.bootlin.com

Patch: [GIT,PULL] One more Arm64 DeviceTree fix for 7.4
  Submitter: Bjorn Andersson <andersson@kernel.org>
  Committer: Arnd Bergmann <arnd@arndb.de>
  Patchwork: https://patchwork.kernel.org/series/1239320/
  Lore link: https://lore.kernel.org/r/20261211033918.825137-1-andersson@kernel.org


Total patches: 2

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


