Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457217;
	b=MVFlV14i7VR21Ot67iHCY9EX0Ztzqul05x7ypI4+T8nTVWq5sr+2PpCAyALnFVwn0yCu
	 k0sc5l07495Iaa5z9ps8e/F0MOc/+qk06Z/El0mJtAXyBdc8MUuYJTwTMboNlQoPFwC8H
	 6jdmNOprJmZUv2Rp9WIbKp3S/jDjcFDzJ65b5lkrSf/TyLVn/mzoEFSAOReYMnHVceyo+
	 KyohzFfXPmhsPnJxU+aK5r2P9fjbDSfGQXh+W56bLp5r/jVigy5e3gGjCYwtzt5ptIrQr
	 65Iue/3IVP8rkLr9VRF0ePSRlLka8XQyEaRPhMezsAOzxsJjqd4uy2jOmbxGDcoqcJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457217;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=PksYp1s0GPZfEE80L6ld0Er3/VwxqwrU5r49wTn1jSk=;
	b=YALoStZKF1DMaXR4Zs9FrFM5WBdKPG/RewalyQGh+xt//TCKkPeYahBOmBWsSO61tBtm
	 OjAr/1+nbfimSydmRnxTFRxkM0XgbWLkszP+Svy4u7CptYSTnF6mF3JjTNkhQqmtW1JVV
	 kMKuQwffO7Rkj649I7k4I+GlhCrvFfnvIgSveSbSumE+y/GRfmcocCQ7vIy8eS05lxHTL
	 pdcEIrd/awDKsJZLyYbQ5rWeaIitEYpVJFNQy+yCw/QwM8nKy4BqIXBlk1vItVdsuxxxE
	 Rxg7AEojgXcz8Ypdo//By3cg2/u+UWL88Mf7udizxz3Y6VuBFWeD+tbKDf8bbSRe4+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSCn2uU0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B1F606A699
	for <soc@lists.linux.dev>; Wed, 16 Dec 2026 21:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSCn2uU0
Received: by smtp.kernel.org (Postfix)
	id 414C71F0156C; Wed, 16 Dec 2026 21:40:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A1381F0156A;
	Wed, 16 Dec 2026 21:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457217;
	bh=PksYp1s0GPZfEE80L6ld0Er3/VwxqwrU5r49wTn1jSk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MSCn2uU068xJ31Gc8X/dBttyQf3PCpdYb0aqvzfEB9HaNSY7KeP3XhVahrtHKqUBL
	 rycF1CnDUufKuR5/gYFavSNfEwNrGNKTUUq1yZFM7MksOj5VHU4FX4p6QmeQGPjiJg
	 CjOowoSg1Bf9tb/ArYMM+qR9IYMRIChAG0qRzGaZXho5qMqVjU15Jh3HgstHfAAYgt
	 o0Z189E8eh0knrb1F0MlGYrZcNgO68+rVsncYio7+iYuIwb072BMabGtgR6Ou9Wf6Z
	 dwXpknVj7b1NrDJjfrM7foBPEyEHnjPtL7VNzh5qSQP5Ifehv8il+SU9/WbKREpHqD
	 h4oOgcR+nIJdw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C8C73808236;
	Wed, 16 Dec 2026 21:40:17 +0000 (UTC)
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
Subject: Re: [GIT PULL] More Qualcomm driver updates for v7.5
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179745721564.1947054.2422001308687506025.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 21:40:15 +0000
References: <20261214222550.1458062-1-andersson@kernel.org>
In-Reply-To: <20261214222550.1458062-1-andersson@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (for-next)
by Arnd Bergmann <arnd@arndb.de>:

On Mon, 14 Dec 2026 16:25:49 -0600 you wrote:
> The following changes since commit 584226828529dcf48627161c0f89d170fbb33c37:
> 
>   soc: qcom: pd-mapper: Add support for Qualcomm Maili pd-mapper (2026-12-09 12:48:52 -0600)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-drivers-for-7.5-3
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] More Qualcomm driver updates for v7.5
    https://git.kernel.org/soc/soc/c/de3726fbc0f0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


