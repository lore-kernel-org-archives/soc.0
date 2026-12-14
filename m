Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245970;
	b=ZxJCfPCApTzpLR4pgHfnY5PzZZdbAbxO744QPAucPt9m9QqZMtQzuh3z28ZMsKu9RerW
	 aAHgsHIbU2n7mKM3SJKz/BOIkA4s/s2Mk1725BVEKDWi99hfx7jpf+iHGKq16xIjQCij4
	 e8wIzi42NDt4j1fHmHTWy1jGs5M/dl+u833ofGKzNtuAbse0ny3V+oaXaL7vJq2E+p8y5
	 bXGxKjR4s0TJmXzjznahupadNKy520bMBzbfqblr0wETCPHwjG7b2BjZXwcUCRYmC23US
	 BEYlvUOtc8MuroNaEbXy/CuYCsKArdWW22OdRzzZn1BhM9dCibHsOXsINaAW7M+3u9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245970;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=0ZrhsiUNlnLj6Ai/1oecpuSLi3uFsbOvbgOvpfxWQJA=;
	b=QCycPkbPbgw+MC02G1LTkhN1vofQLqn/mxrIQylQMjqnx6Es1IF4V7WhF/gRCytVF2w3
	 Do+0JMtLxZa0hporB49GMtAOSJAKNZkSj2WH7ReIFUP6AKlOqtH9jgADVbxfMFXUho/jA
	 OfQ/+Sc2bQCbUOZMGEG8inyYh4JdIgIgtnz95tvQAOoUmgJjRd5MsThJwAGbFFgSkBmYx
	 hKbAWFQeKogh1Nfopcf2ggK5Ch1xBxBRI1wL46ibaeU2wHBI+nOc2MFdJftyIG9/yG6Jl
	 /2mkmWlX9eMSAQB90WQc+TdHtO2OgafGQ+Pqh3GQqY/ERutLreS2Tbt+uvBLXVQkI0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aG6kOQie;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124BD606A327
	for <soc@lists.linux.dev>; Mon, 14 Dec 2026 10:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aG6kOQie
Received: by smtp.kernel.org (Postfix)
	id 9E4E11F00936; Mon, 14 Dec 2026 10:59:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDBAA1F01564;
	Mon, 14 Dec 2026 10:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245969;
	bh=0ZrhsiUNlnLj6Ai/1oecpuSLi3uFsbOvbgOvpfxWQJA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aG6kOQie9h9vS4KaBZacxDS66yKG8me1VRXzPIQ5kuVbCSaCAgr2wouY61crzBYdP
	 VM4/ABh+K+gpSQ+HvBBqIkkeGQYxumfNx2cQDGLNgAnlXfVGfPO0Gt8H/iHb4ztMmI
	 knX/aBuZ8ngmw8h7CYo1fKs6DN+t0pz1fdD2mBsCBlaYPHUmbKmGqrfDOOb+/sYsfp
	 rz6qP0IydvtG5EsW225bssGubxAMg/3YN5jS6lNrf1WfgrIoJGgNjLxulxBCph2lFH
	 cKoijyaF3P4dw0dRyw5mhZXp9sZ/dCaeWf8iPisV1HAipPGIsps3J0RXh6IZpqqBTM
	 PRm0akpBIbFPg==
Date: Mon, 14 Dec 2026 11:59:26 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: nobuhiro.iwamatsu.x90@mail.toshiba
Cc: soc@kernel.org, yuji.ishikawa.x51@mail.toshiba, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [GIT PULL] Visconti5 SoC Changes for v7.5
Message-ID: <20261214-tidy-seahorse-of-acceptance-b5afff@quoll>
References: <TY7PR01MB14818E556548FB0B29D607E89CD4D2@TY7PR01MB14818.jpnprd01.prod.outlook.com>
X-Mailing-List: soc@lists.linux.dev
List-Id: <soc.lists.linux.dev>
List-Post: <mailto:soc@lists.linux.dev>
List-Help: <mailto:soc+help@lists.linux.dev>
List-Subscribe: <mailto:soc+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:soc+unsubscribe@lists.linux.dev>
List-Owner: <mailto:soc+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <TY7PR01MB14818E556548FB0B29D607E89CD4D2@TY7PR01MB14818.jpnprd01.prod.outlook.com>

On Tue, Dec 01, 2026 at 05:21:34AM +0000, nobuhiro.iwamatsu.x90@mail.toshiba wrote:
> The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:
> 
>   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/iwamatsu/linux-visconti.git tags/visconti-soc-7.5
> 
> for you to fetch changes up to e48f3be8dfd425fa431439758bc32b5145e2d9db:
> 
>   MAINTAINERS: Change ARM Visconti5 architecture maintenance status to Orphan (2026-12-01 13:59:38 +0900)
> 


Thanks, applied.

Best regards,
Krzysztof

