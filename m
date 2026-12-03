Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796284648;
	b=veONbdWyZ9IneCKtjIjW4QxAyu2XA0WSAfJAzoJHrPet1C1vNjkw5M6zroT2JvP4Hkfy
	 to++s+Q7FO1UWVjkWZqHMR0tauX3bMtlTfI5z3JASisnclGM3fNPKA1nlOb7zBndhCDdU
	 oIQstFS/lR4FBuORgjn0wJo9EMu1pXU3TNcbtaIEIjb/Fmr3Ta+pAKPm197hQAXb7Ysxw
	 fCTostvHQkGucjrQQHmZ4t9Ji17TXA9pcJ49FBLROjQ0KT3EyV5a3r4RWbTt7AUGPUbPU
	 F++X8iQl+jphxN+pNxHe0tMeYqGwviRekwylAVF4w6LjJ1C6REtt+ikGskLGSakX3yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284648;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OQC+eKo8/qziP0KqaI2JDE0BQIB7Gbx0DijU97P1bWA=;
	b=4rOZ8enYtitrK7Jva6ZErXj0B3ocTVhVMgRDncZTrgxrwAbpsJGfftCgGEhX24aB4PrK
	 mdaj6cvRB0iK3nU71ZYIXdDxD/FdNmYqeDRjQ5HP94j+WxSn8Rnm7IEPUK1+WdAQRoNtp
	 hHIlx5UciN9VQmQxRLDK9yP8OM9WvO69OTb/lYpaW2/+UTtALF9Cfy+KL+3HVyMh4vW5h
	 eopDIWKg48QSu9gBLqge4qC5NOLE4E/fqGtQdiDDKiE3ZhmJo9ThIiO6zpDFW2e/dl2WV
	 0Ne0HMIw/hgUlPNCxRgxmTY/kwEq10/j74pY+bLkyGqUyUaqrGsWEm4PEfPj2rx1Yig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R2DdiNUx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="f/Bn4PbJ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9279606A32F
	for <soc@lists.linux.dev>; Thu,  3 Dec 2026 07:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R2DdiNUx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f/Bn4PbJ
Received: by smtp.kernel.org (Postfix)
	id 9B6A51F00899; Thu,  3 Dec 2026 07:57:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796284648;
	b=NG1a2ybbUzbZw1lgOXJqAo0JqRfPSV9mFWwmlyQpt2i6vPSo+6icd1sQqjezjR8jE0lx
	 UUtd5Xfh+nLGqX8BH0NSeXsgIlmUQMGYn2A74qj6Tt535FgP0SdHoyn7RINMDamq3jFkO
	 ktFqeQlu4YuYxRH6DGAGQLuvh8TIoevajE+qu6qAa5X1Vph2HWF2a0QqLWQSfR9bTXqfz
	 6trvPY7hnUDwJuk/i49MxugfMORw+A+56Zog/sICL5lPbTl/mu9UEdY5lp//alxM4M9U0
	 CyaihOtERq8PS4SMuAQi9e5rDoUiqrdpCfvJvrGH47tSuzb5gGMXvxiXoP81duPHFJg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796284648;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OQC+eKo8/qziP0KqaI2JDE0BQIB7Gbx0DijU97P1bWA=;
	b=azZRMEUJ4zGPbQyS0sufuL3mkbdbMMZpBUX/vKxEuhnKGUSPHJaAlA9F2sNzHpI0PvWE
	 XqM3da9fwNFSKVsGXcXTdO2lR/aPaU6jVBoAa3JpCCjGQ8pDbC7OmY88Ll4c+UaFXYuID
	 zgrfwVsDPcc19580dpa4f3l5S+qcycE/v7kHqBUv12ENhdkBglrDnnXsmD6tqPLyPuNmB
	 k5fuk88MNdExitGhVwVi2l+IIr6u/ORa+iWTA7W/OI3ZFZonzg8swhrsMp72FRxO2k3R8
	 tvQ2Gcr1MTha1fFGYmzkIAgT9xvw0lz6Ici/6ppCTQpYMLxmyiYPApQccFVztU0mAig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R2DdiNUx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="f/Bn4PbJ";
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D884E1F00896
	for <soc@kernel.org>; Thu,  3 Dec 2026 07:57:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R2DdiNUx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f/Bn4PbJ
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org D884E1F00896
Authentication-Results: smtp.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36k0Pa2837709
	for <soc@kernel.org>; Thu, 3 Dec 2026 07:57:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:message-id:mime-version:subject:to; s=
	qcppdkim1; bh=OQC+eKo8/qziP0KqaI2JDE0BQIB7Gbx0DijU97P1bWA=; b=R2
	DdiNUx0hz02tb0ZKfxvz93rWtj4s133956gqNO4d68yvgJknmg8PRRjz9b7R80yV
	6hpAXM6ijS+Y5SwbQZwnB9XcDXOGRfL5xilzQGUDZuJ/MJ5jaaxzvanVq8T2cnCg
	Yec6V+oIunr4syy4N4vOpYa5vg+z4pYXZIF/9oOKeXO5e5saSGMK70Broevb1Oky
	lck7Ildiq3Rcmbo816yuxEJ31eAsovPuNxZXVTe+8992Ld7cGz8jBOUZ4GqbP+NS
	mrTHbz1OLhhqSJsfoFIMU17bX8vNfdiZvtHiLS9j0khRJqhhQlSTqJcv6M3NxlcY
	5EVyBXsfM72CuioJltHg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y78nxt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <soc@kernel.org>; Thu, 03 Dec 2026 07:57:26 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9496ff065bcso615373485a.3
        for <soc@kernel.org>; Wed, 02 Dec 2026 23:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796284646; x=1796889446; darn=kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OQC+eKo8/qziP0KqaI2JDE0BQIB7Gbx0DijU97P1bWA=;
        b=f/Bn4PbJvAeQvstIOGso1vypW7v9etBFqt2CWXYuJHIOGHohKy9jK5Q9ogWRCqnYlo
         Yx/yabe3Sz+ufkSEKIGUDaRCFT2lChwKSmwLyiMHJw83mljtPSa+E2RakXUlAA2BbDGW
         UP62UsgyIuTZgCvQGyemqQ/Rk2+iEadZpx/nWMPgvk6cgOCPWwpRkjXsWym80Lvid2sU
         C1Vw5HyBu9lTZi5T31Dcf7o7e3ekBn2HQTl4yRCzdnhat05sEHN46w32cF7/w27ZM9jL
         SfiNsKZvYyc0Jiz/CbDMEz81Dz58iXdfVe9lLREq0HXyhsTyQYxps1swSP1gILLyFya9
         JVoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284646; x=1796889446;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OQC+eKo8/qziP0KqaI2JDE0BQIB7Gbx0DijU97P1bWA=;
        b=x28vF+ILceux9U0lXMME76PKqq5hA1rFEJGps3K57qD9sF7DUuNRzmfrkN7l/ns93O
         NQYXpqrXDz96dEELRjzii0vMFWAXq43LdpSZjyNlH7KM8Rkw1eRe8jfZq4V8TbR7tpLS
         S6+bP6LcSOdwdGq871TTK+nQwh73cKGPqb799HKdbU8NR8tsfK1cSLHTxAck5Xg138gi
         b16GfkKTbCuPfeWxmoPutn2Styah5DpSpBXDU311T3sS+88MrEjbIb9noXQ/lv/t19Dl
         K9qMK+gveXNyZ0kwdHiqnGM+Lf+EDJ+b2e4Sl8lAAI/ghRcVvCqwWlmEX0e3z+lP/OKU
         oABg==
X-Forwarded-Encrypted: i=1; AL+hErHg9bscmDYgbW9A/YQFHMIOupy9kBJ3lF0iBFParynKf3cw27fncLBMRxTD+JlGaWTjggk=@kernel.org
X-Gm-Message-State: APuU4Z+Fk5QHbEQHWh7+VnZC1UYc7To/fH5h4UM9Fg4ecBTLLYWFU+Iu
	X9QKQ0FesQJpdxzQ9L1h1suA7YDE+d31+2Ax2XNPkntoJ2WbVQEB8VvZCtYlDNhPNv+oHxlTXG9
	MGzRv1K2DhGZDw7Ea7EqmJZ3fLvPDZj9PvCFN3mkbinG0R1VS
X-Gm-Gg: AZFdTZcPi1trpaSHz6b2lXCms9rM4t7OnAbLo/zBYHt0i4aLEk2SLMWQJppFjpQaa7g
	f9GVyGlMFz7b9AHLzOcQcaR4HY9FVhk6UBo5LI356dQaKT9twvk7ZxiGEtmm/fkPVp1NY8El6fl
	8+IQNm23hC7FtN/XxXEqwia4LGPMG1xUEXwuhZ8If3XkGL6LIb9ZEHA42/5BhybW8H+xQp0QQJr
	EU07T5Mm8rQR55qwwl0APmzmGOIs8AmPEKRkAIUTUZ+rqSTpSHfbaCaX+58fPCx8/XCsCwoh2Q+
	UVWYXOKtvw2Vok1rpnOhR9pIZr1xbzxPx+fguHyxX1Iw4i1moBq85aNWj6oQd4lo4FWCzs8GLkm
	XtjeCQ3+ixPzKG7XK0Dyn6CbKqse7YPPmcB978c45Bpdn/MiQrI5pzHhn2DzMbGIDOZkLPdkS7M
	f7UijaCB83FPGI3uHVcZolemBo6D/BOwlnFqGUBcH5jovqh2d+k5h6c6DLO6q6IN4M3fdkq8MBW
	Zg=
X-Received: by 2002:a05:620a:2605:b0:949:70ec:7e7b with SMTP id af79cd13be357-949ba9a030cmr7669760785a.34.1796284645980;
        Wed, 02 Dec 2026 23:57:25 -0800 (PST)
X-Received: by 2002:a05:620a:2605:b0:949:70ec:7e7b with SMTP id af79cd13be357-949ba9a030cmr7669758785a.34.1796284645547;
        Wed, 02 Dec 2026 23:57:25 -0800 (PST)
Received: from rayden (h-79-136-84-34.A175.priv.bahnhof.se. [79.136.84.34])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea8063sm1420081766b.45.2026.12.02.23.57.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:57:24 -0800 (PST)
Date: Thu, 3 Dec 2026 08:57:22 +0100
From: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
To: arm@kernel.org, soc@kernel.org
Cc: linux-kernel@vger.kernel.org, op-tee@lists.trustedfirmware.org
Subject: [GIT PULL] TEE fix3 for v7.4
Message-ID: <20261203075722.GA132907@rayden>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMSBTYWx0ZWRfX4+cWUvCoPCbg
 c+EiiZqy2iTG8LAXcHBlHaHDDItqm5/Nme/zu9zbx05O1bNsvjsJYM0DYZEBCBZjL4wJgmSwVvi
 pvFveXZt0K6xzvrnFccxohvdR0gD6h/l3QsPNq5pCNdITqBxJeq5KsAJ5AjETp3dWX9lv3PzHOQ
 CfrNTAoRyNJbEGkFFhobaKNhakeK4IZ5J1RC7hJSQmI62PQi+0UJ+zrFcBsbqqbcmu8Dfqg2bai
 ati9+G7RpYAFIzvZm6ICmcRWPrVpA/SIgTHiF1XP2POw37GZM/rhwpeptDhptFL74u8khRBkhsy
 CRz8oc9If5bAH4utwbIbguHt00h2tL9QI5fXu1fSeeRXsByHjRXil0WDWHHCNouNKAF/rfoRYZa
 QsWFIsUa6hJfe85cQPsdEmplP7MKHvImlzbUC/LE/3gQ9IQSmAn0E98aPrU4jxi4GjMuFyAcbX2
 bfDFus7s8NhzsZVfq2A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMSBTYWx0ZWRfX0GW1deQPLKso
 456syO+Q8eVIquIC3vlCC0gAuSTVfwBhUaLjVZvW3Oo1On6oMgHHVKOtGU4WECZU4pFdLY7BDpJ
 VKQbY9KYOmDPYVNKP3JDtXRGsA+cFx0=
X-Proofpoint-ORIG-GUID: VPzZYphGUigVuxETvM_ln7_2B9s27VU6
X-Proofpoint-GUID: VPzZYphGUigVuxETvM_ln7_2B9s27VU6
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b1120e6 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=dMv3lA6PLLkT9/uWe4YCGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=KyRjHmHKXXPnJxnbqygA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030031

Hello soc maintainers,

Please pull this other small fix for the TEE subsystem.

Thanks,
Jens

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/jenswi/linux-tee.git tags/tee-fix3-for-v7.4

for you to fetch changes up to 12f2ff98369b3b1072e8ceb98f3bdc13154304bd:

  tee: fix page count in register_shm_helper() error path (2026-11-05 13:44:45 +0100)

----------------------------------------------------------------
TEE: fix page count in register_shm_helper() error path

----------------------------------------------------------------
Shukai Ni (1):
      tee: fix page count in register_shm_helper() error path

 drivers/tee/tee_shm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
