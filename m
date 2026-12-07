Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677222;
	b=3h/UEaHYbAz28w16CZFdXncj7J0EYGjVdx7ZNb6NAWnTQt0RAI2zrM0erndqt43oKWKa
	 FWq5Hp0qMFhOfhD2AzeIIt33dPbVhH+YP4r5fJ8Whw3Js3kV5K57+hjEKhWHjrOoNT25O
	 qJqAERPcihzo/uTarqACHj4qWkS4Ys/mQY05Fypkmqkeic87ysraa6NjlPwCOfpdcZEbA
	 WTGKeIt9TEg14r06Ij6GqcNmzh9LoV8wBd2mrtZQAAds+k38ypYuS++76xi7R9FOvqNpe
	 gtgq5iVwoZOc/RioWZFABbUNHZDAgxfKf5+W0GnRINh/8Y5Qh1JIivTs0dB59+AWytA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677222;
	h=Received:Delivered-To:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:Message-Id:Date:
	 References:In-Reply-To:To:Cc;
	bh=FRQGB2q2/h6a5Eo6OoKuyH4xK5+Pk8kkPLNb6gRk1Xk=;
	b=kA7lnqiL2Ijf/nvxsudac+NCVGuM5XHnrH+5hfgq5Nup0fc0ijUKXy+4+tKlUj2nZ3X6
	 cxt1GrJNdBqSFDS8PiUacCDM4/l8RR4uhwuTPGLdMXwz/liNom51pavirEes0Eb5j+j0N
	 8mdSCJZkOm+X2CdqklcMqR3lSdD7uFI3BDXr+4yREp58rM/I3xew33W1gI0EwtypPuSqC
	 1se3ywFh7tJ/ZbqHT0W/zECmd12YycpRo/vit3o0OMyc0JN31SxCSkPwUBILwJsXJxogA
	 0iHeh+RbO7csA5X1mzw+ciJxghxNFARvWSSJTLmv0v/y20OGrwMWSKECx+T7MpP0rfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtjucQnL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A71B606A31C
	for <soc@lists.linux.dev>; Mon,  7 Dec 2026 21:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DtjucQnL
Received: by smtp.kernel.org (Postfix)
	id 3E6511F00A1C; Mon,  7 Dec 2026 21:00:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 285D21F00A06;
	Mon,  7 Dec 2026 21:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677222;
	bh=FRQGB2q2/h6a5Eo6OoKuyH4xK5+Pk8kkPLNb6gRk1Xk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DtjucQnLSenxFC7JhUCECC7TEr28dz0gpNsAHVgBL9daOIlvLw1KyKaniCUjSYi9P
	 Ugyr6y0EVtcOolaL/ISL/4UJ94Vrx2ki9RBzrlJALdbHm7vZsMC2zttXZbV6Bf2ZmC
	 r/Cd8YhxRdnHY8zHvve2QatWKJx4sA83hQz6sxU4Ybp9Nu4UOSX+VL7k96f/dSGTts
	 EjvGIQcoKsQ//BjC10/aOPlu8gtQij/JStfB1yV2Jq9TWgukOFigXtbAaPzbKpaVO3
	 AxpOXRc+8OTwRdvmFUWrckHDjx1lXuF8KCv9hZMqKCiaVTo8Fh0Htcz6ojmX09/FmX
	 SjpyXEG5X/wCA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C887380044D;
	Mon,  7 Dec 2026 21:00:22 +0000 (UTC)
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
Subject: Re: [GIT PULL] TEE fix3 for v7.4
From: patchwork-bot+linux-soc@kernel.org
Message-Id: 
 <179667722065.252489.8980935834199705460.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:00:20 +0000
References: <20261203075722.GA132907@rayden>
In-Reply-To: <20261203075722.GA132907@rayden>
To: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Cc: soc@kernel.org

Hello:

This pull request was applied to soc/soc.git (arm/fixes)
by Arnd Bergmann <arnd@arndb.de>:

On Thu, 3 Dec 2026 08:57:22 +0100 you wrote:
> Hello soc maintainers,
> 
> Please pull this other small fix for the TEE subsystem.
> 
> Thanks,
> Jens
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] TEE fix3 for v7.4
    https://git.kernel.org/soc/soc/c/60c084c2f6b3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


