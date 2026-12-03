Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796288819;
	b=afhoXTRmIr96kJWll7cVS5goMIw5F58ir7Gass2OaOawwnD2lu5mSuwUwNQUEhiVRDET
	 SbuOC1NK3neJK5OtRbQVUHtuxD0QcpRMzTJ0rMII0rLfdtHwPZRboM6ErU/yAkhsC6YQJ
	 mrT/UX81N8Q9jX6MqkvKsLZeilctsqfEyQD9NJ9c4mAqOwP16+H9M0kePRJfSS62D2aRH
	 d3q/WI3QQ+xxS09J9TLZfjBXCE3pkypb9TcUVCV9E765GnY0VBcve/fXyXcDvbSe+YCQd
	 lY0lsU4RoA1+SGI24TgHgP8+BFNutr4W2sSdaDT0V7EmaT/37s6FSFVYx/Gk0Sig4Qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288819;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qWVqIlGZEKqK85EBQ+khgpvcDYAwCF9PgEu6mjG05ws=;
	b=oCmKiIOpLC7qZXfgXU3bWvC5O11vbPf9u5oQArNkkn+KH1aw45wvdZ/Lk2kkhqfvkdKh
	 sc0I11a5vKgzsGs5Soxl0+9y9l0fAoAtYJqgfX7fCJ24yXqWZSfiqBxowDdIZI9SQIXMI
	 I/a2ibSIGxrGSnXEC/lHcJKZ7wRAnMsCFM92dcqBN23NQcE9cotxgm1tAx3j2eI6cbCrg
	 uF2MLA7Z8CoF2tLNOhdjXZilQ+s0dAb6JfpEG8cw3wl4Byduht7GHHOrM12qXGIxwrNrG
	 ALtJuRXjg0NYeQagKBjn5Hh8jSshoqEIRNnk6EISnVr2zjZs3FnVYt6M/uSPe8qdHsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gQ2jnfuj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VSc2OGJP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3ECC606A334
	for <soc@lists.linux.dev>; Thu,  3 Dec 2026 09:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gQ2jnfuj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VSc2OGJP
Received: by smtp.kernel.org (Postfix)
	id 6E2C51F0089A; Thu,  3 Dec 2026 09:06:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796288819;
	b=RllEUeF4KPQ/WMafQYnpoFxt3H4dS8sXNsZY2BfUSpdU80KxiQygyaDDpc+usyPxv9hQ
	 oxWlQho95PYT286WShbb7e1QJwcSKnlAp4NiWk3Uq5aT0t4tWHasJlhys3cy34CoFJcu3
	 Devu7SD/81r91fHFxl9YjyASS8zoVAXdZ35SFZju6AAk7H2XzrwDhXeO/n+nX7qw4vhXt
	 0tKeh1fJf/6zlUykKLblxA3SDzDLdRCuDz29edkGvpFvczn0HX02mYSnXnmlho+/noe8m
	 4vlRcGjDgj0oYEsCCdl17izu8fJyByh8qas1RlUL4PrTlj+V7utsntplJpgom9EN5pQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796288819;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qWVqIlGZEKqK85EBQ+khgpvcDYAwCF9PgEu6mjG05ws=;
	b=RXPreigaKAsBZ5grF6d1M8MV8SHvB5BQsBffWiAQ3vytf2fZYWc9d+VrhBnZ7w4SRJPN
	 jjkNfz6yEjHvFN2fxtEeK6u1EoWT0E+ogfSMiKUEAO2V60vKfLQoXLTbuVuWb/SdPG1mk
	 8Osjjx6eKhTQQ9Ze9M+/y4n0PCra/kRY7n68hqIWJLV9r3qdxSCEYlp3jID1bdjFUNX4T
	 IS0TpFgs68d9LEHvgcdjyJnFqh/TOlr05A4W8Y7dvtEhF6POvrWLkdz9qE0xxLq2DKhfO
	 xdxNMsgyFJLLd+ArhXb8Ofl1DWyo9hpstMjqDqj5tDzdZlQ2m1v/JG2hBQCqe3QUrGQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gQ2jnfuj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VSc2OGJP;
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 586F11F00893
	for <soc@kernel.org>; Thu,  3 Dec 2026 09:06:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gQ2jnfuj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VSc2OGJP
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org 586F11F00893
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B38Qeem3350957
	for <soc@kernel.org>; Thu, 3 Dec 2026 09:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:message-id:mime-version:subject:to; s=
	qcppdkim1; bh=qWVqIlGZEKqK85EBQ+khgpvcDYAwCF9PgEu6mjG05ws=; b=gQ
	2jnfuj6Sq2O0YhCamLEz/EbtiSTZKP21E7soVHIwASfC91TSffFh6oddgFK5tuLM
	t1INAUc+AGW0yuu4T+rKqlfZeWyeLkE8COMDTIlJW6N3UKfsc0G3OmF29TaXeMqR
	D6Qn2UTfucKVtJSHYhSb6+l5q5Spx9cftm/nuQylyxTEW21GJkkOwdsJj+dVOCm2
	Ibz1RP8ZPdAkZsmb03ptbgtAgAYHpUcXaKV1Hr6YyNvHdonfpN6hciOM8259BxIv
	S5UIcxGxeWImwEXIXxJlZmQVVRSivLO+6wbO1Zp9i5tuG+jWi+q+PLyVr646Brgw
	Zc6ToV3zdLqN9VxJkLcQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c98aeu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <soc@kernel.org>; Thu, 03 Dec 2026 09:06:57 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93cb7f9bb86so2752356985a.2
        for <soc@kernel.org>; Thu, 03 Dec 2026 01:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796288817; x=1796893617; darn=kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qWVqIlGZEKqK85EBQ+khgpvcDYAwCF9PgEu6mjG05ws=;
        b=VSc2OGJPd0Ugor/ORHsRcGEs4yAMoxBMdYlM5FFUx4mGXvfi2Jg0ffJXPFv00BFLz8
         2XOA1ilJI4L5M9uyDYpskhvnXaNw0HvbuX+9aaZUch3GRhHOc0KKwqZIKnydr9lQgLXy
         ZdmGruKWGmDJW6hFjYUJcvtvZrV8BeLabg7mZv7u5RuiyQIbd1TrKSF3cpk15U+jA5NZ
         jsCYkRS0Fbzcg60Z3xub/IK6Q6CD10queBLFn/OLP8NB1/DnQ1YABq6QAVaWuoBEqONR
         JjC/VI4NcGMgg1poQ9TqFtEQ/WZg0WjI4Sar2r1KL58u2pSbBA5GKcMrKvKbYZDBMjHQ
         VsCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288817; x=1796893617;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qWVqIlGZEKqK85EBQ+khgpvcDYAwCF9PgEu6mjG05ws=;
        b=LWqWPNwue1XGHNe6y9JPSjAOpKdiW1MFLCM/9FoDNa0HXGpTnELakB31r/jvxTIUIA
         OpHPS1ln7ajJ0qvS+h8JeyyxJsuXZ8tR38GWjDCPbDdvlx4roeF9EXGwgIFw7a1Fl/bN
         zkqfzLN8/HpEP9qNora9HxNHM5Xw0vg2WPKi2HBHsYXID0wge5xg1Z6MQFZNz/NUmcE0
         H+pny6DElb0/Z/xQ2Tr8SyreSnwLCPjQLiSQFM202evP9tfogqp1TCTLzKzgST1UjdPj
         c7G2q5JfnVMfQS4OH+aLQEsLAwTgJlz46GygrOuplm6QIeHZgG43v+VoaBg03Cxz7AII
         +OtQ==
X-Forwarded-Encrypted: i=1; AL+hErGKtYzG8vUW2A/wO5oQn+EiZas0efIQmRUkcOlTBTDdCTGIXrfPl7AoES4GmjUM+9FancQ=@kernel.org
X-Gm-Message-State: APuU4Z8jv/ZKhcjc0bN3VX3JxP4HDvKX7fXAeAMVTl98FdFKvOaSei4S
	bFoXJU56LLmAW9v61YgDpazGLz6pE/8SljivgUzEoHKPsAnwh/B3YJaQH5AICYHDNmSEVy71MSJ
	upY7OU88MRD+OchSNNUVvaop3WMMGmVHYiCZaZxmo9k0gdw1g
X-Gm-Gg: AZFdTZc8c2U0bSJ5SSU5jwapZ1RpEOoB9ffdl3VjZNqyP9hj/81rvvRSrZ98L/zYh6v
	b4xojCSOLCQMEUHVTtXWOTfpFadTeJdLYgjUXLl8lSAHG2w1te9+3Yo8de1MrEGiXLULWDscKey
	UD9Yfgg+oiNfLBXcFKR5KNgES+HEImhwDOHZrAYRXCQChopuHklGnMKZc6e6wtYSrcMIKVoyah0
	KCLcM6Qa/SF1E+cJJE0moQYPieHKAPyicY/yf6ea1pviqEIL3CcUGxsEx0brsuTCCEA3Hmk7hNt
	efGYE+hHnRkSwKbXNB7gzOljC66ALi/thQVimYis+cMUbHlsTSrOKG9zec2izrP8sBk5imHK7E3
	4LfDiLcvg9v2vzemjS4E79+nTUO9ms/26/m+54VHiY/wZbW2J7x3nOd87h5Jny1ZFVASCpgaip+
	tvdZ2vtj9cbdl8adbUx1AwvpErnTF92NcZZwbFnIPBr+4TB7YnSABKbpY8uJqQYM/x1PXufWr20
	Ik=
X-Received: by 2002:a05:620a:1724:b0:949:71fa:5b0f with SMTP id af79cd13be357-949baa053dbmr7848727585a.61.1796288816575;
        Thu, 03 Dec 2026 01:06:56 -0800 (PST)
X-Received: by 2002:a05:620a:1724:b0:949:71fa:5b0f with SMTP id af79cd13be357-949baa053dbmr7848725285a.61.1796288816079;
        Thu, 03 Dec 2026 01:06:56 -0800 (PST)
Received: from rayden (h-79-136-84-34.A175.priv.bahnhof.se. [79.136.84.34])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae688f8sm1469279566b.25.2026.12.03.01.06.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:06:55 -0800 (PST)
Date: Thu, 3 Dec 2026 10:06:53 +0100
From: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
To: arm@kernel.org, soc@kernel.org
Cc: linux-kernel@vger.kernel.org, op-tee@lists.trustedfirmware.org
Subject: [GIT PULL] OP-TEE update for v7.5
Message-ID: <20261203090653.GA138817@rayden>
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
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b113131 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=dMv3lA6PLLkT9/uWe4YCGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=Cb2_Q8YfTQsDjjc_npEA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 3B_hNlnPxdl4zHEFeCnk2GGhzLoTgCUN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNiBTYWx0ZWRfXzRYh90xcA753
 Td0ai3AqugSNK9oVIpaMVrabBMJA47DByjnPxwNud/p8al4xluPrForr/N8GGB1u4iz5Jb2+kHG
 Fbe8a60GepU7Gp44dPrgeJycvcOX8KVedbvlTgZ7PAB1T8BEemBYgNN4mDOH1VRH/ht42Ci78Vf
 21hNZMkrxTmVo6i3iyNQl6vR1RsGL6t5TMqDd/pQw+Fb/SKKnwN5F+cixG8ff0RjWKVDXaP4Zh0
 N0CZPauTLvyJ0rdi0oll8Nj0fEPkrm2X2UIlRJv3//k1XztVKCf4JDPf1c3eDPW14t2bjVYZOQO
 m8itAwBaG5zvofgr01ZACxRvpiK5kRNlGmlSMDTebO+zJcqEP7kolT3ezLbD6UhAmRYXhICH061
 PV5XAr/A6IXD5DQIeX7YLkHOabTzHtLA/YX93PrrP0jhTImF7c3JI0ooYXrsTf0RyfmTpMdgch8
 zMAKmnYgdgbKwmrarJA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNiBTYWx0ZWRfX+EJfVtNXa4OO
 3NjN2MNt2f+2WBqCl05AhyRTXb0HBH5Xwe7SSeAfd1G3x8HiyA/lCOFisHvCYF6ivueHw58ba0t
 teytqT1cfhzabfc9CkZg/3uEqVJgWUg=
X-Proofpoint-GUID: 3B_hNlnPxdl4zHEFeCnk2GGhzLoTgCUN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030036

Hello soc maintainers,

Please pull this patch to only build the SMC and FF-A code where supported.
The OP-TEE driver is still only built for Arm, but that will change in a
not too distant future. This is a respinn of [1] as requested.

[1] https://lore.kernel.org/op-tee/20261002145140.GA784348@rayden/

Thanks,
Jens

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/jenswi/linux-tee.git tags/optee-for-v7.5

for you to fetch changes up to a8f87bc58da17eef9467c4231dcb216e932fe055:

  tee: optee: build the Arm-specific code only on Arm (2026-11-05 13:38:45 +0100)

----------------------------------------------------------------
Build the OP-TEE driver's SMC and FF-A code only where supported

----------------------------------------------------------------
Marouene Boubakri (1):
      tee: optee: build the Arm-specific code only on Arm

 drivers/tee/optee/Kconfig         |  1 +
 drivers/tee/optee/Makefile        |  4 ++--
 drivers/tee/optee/ffa_abi.c       |  8 ++------
 drivers/tee/optee/notif.c         |  1 -
 drivers/tee/optee/optee_private.h | 39 ++++++++++++++++++++++++++++++++++++++-
 5 files changed, 43 insertions(+), 10 deletions(-)
