Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796791649;
	b=0aAX8uyYsQTrnGptmX8tMXibVHqIA1t3EVn3tvl8OkTFp78dGafz532Xxe5dQfCQUj0h
	 FDiomDou5InxEP5cX5UaxHZe0CJOMqNJN9Neb6mUdnROwkvB0APjCo63ut0lHOmMehLXY
	 Nhk8QmFnxyuI5gNQzBqQ7b7x5NU21fnY5U5lwUHf0arg5SEEbDuom5hyJUl4HPxYDEgIN
	 73KGTPlvLkJCBwgGGBRY6gZi4/r2/zqTaCXSYouRD1fX1hsOmHAWLJXzVhdk1e7re1ogs
	 Zv8eTudvfVW+yfdHsJ8QVXchjDo85EzqJnl7EI7QfZFGDuEK+Vbt0rWCz7J6kpyzUfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=/gM3YFQfHrrxtkX8fTAeXzq5Gae/U15rn9EJz5AaXak=;
	b=IpQBT8IA+ST5DLiTb9LSA2Za0+TvXD8ElPL/yjOv5PWXr7PWT8K6gip8o38ddD9oFtNA
	 5wywGNxNUdX6NNG9L0IVHZ9FF9uyAvTYmlsbTzFCeeEzHqSc67pVJyaIgs6EMSAcD6h3M
	 Ik02i2ZmsDVvZxDxZ/tJ/FiTa+AV1E5dJdghjcnIcicjCjbXjDuOHZ8MSVnKVOIAiG5Sg
	 dBvJDJrKqgmJ7XrjJgUbPvwSee00ZCr0HuGnsRBQ2q18ka+4tEqXS7rFLLdWe+8jTkFI2
	 54Yb561Nbs7O4dPvcEeScOxvEPM/Wj5b/hiBtLZUOMXXQQh0n9/Krz/2e6PlQ/uzrwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=EBqOX40R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3507A606A31D
	for <linux1394@lists.linux.dev>; Wed,  9 Dec 2026 04:47:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3507A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=EBqOX40R
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-475920b9ca2so192936fac.1
        for <linux1394@lists.linux.dev>; Tue, 08 Dec 2026 20:47:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796791647; cv=none;
        d=google.com; s=arc-20260327;
        b=HMRCQ2CTAFDL+GRKKz7SVrx3KqMJcA1wj9xxqv5ZOrzfRhSxhfwThX0oCGuRCtrgO0
         3vgcz3GRY8wSVGTisK4x4dhpK4Cd5JsuUJdd1tkdigHEwzmn2Nf50LvX1atIaNNNPx/s
         UXu4yfpgJtSBJj2jYEBIFkx6nkmLita0E6Ep/K5BzUqR+o0SS4I/ekFrX82PO27Talzr
         TJM8nXR9lfVf3NxbvkPVIfLBCml+M8N+8a3sQzLr1f9ETp3TsMbFNkeqoLqxftGSDCYP
         dDB9o20ELdFMzHGmJLWAuHjeEfHf+GXI+je72eBcFgr2xqeK0eoA8kyJiZLu8Da8xoSI
         0ifQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=/gM3YFQfHrrxtkX8fTAeXzq5Gae/U15rn9EJz5AaXak=;
        fh=+lGksiT+PA+rBc7rkRYdlYGwGkF0h2cJWD5g3Qc+ewI=;
        b=AahEY9vufK+/9mlXIRkA4snbH+D1TP3T+dKGy8h2s78Gqh4qgV7i6KFg8bYfyN7A9r
         NDNg7v0lqCw5ewtA4oyPW6jTGzfaKhY9dpkVxsJL/1rLNcfMbFKJc8nSnR7jQg0YQO6p
         icNCtEN3BBvjHs1FxfLXbYNNbiV+SsLPCM5LDV102VzfY8HinVYWJP2X5pPwN6yqlAya
         0uDa/+afevOMLVcXxDayCKN4s2YmMa2Hi9+2/qCLKAb1u9H6slKlETQVUDMq9FmVDldJ
         7nuQLeI5xUXHoo3Wo/sVbhH0Y5rVplY8i00nAq7XFlmJ0IGePsnBDrsjJqFbTT3f2FDn
         XH+Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796791647; x=1797396447; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/gM3YFQfHrrxtkX8fTAeXzq5Gae/U15rn9EJz5AaXak=;
        b=EBqOX40Ri0GLcFwq+T/8hG/12AIsxXmWPbpkBZZMLtve8mlMm1epFbDZp7qAJGFV8M
         zNvLC5+XZYsRbnqG/PX1YOHCc9hqaO73oZ9xgEFlls4MTuXL0fyT8WjNLrfwfRXgiCmA
         Bo6fyMZaJeSWlMoGRVoz0LHbwtIZYleDmSOY8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791647; x=1797396447;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/gM3YFQfHrrxtkX8fTAeXzq5Gae/U15rn9EJz5AaXak=;
        b=c6R/VfaqMPJ5OT/PZkRP7uan+hJ+XAQATQCU7pJhfisYVFChGHaDKph+x8cVKxWo4f
         KGcr/rttG4afQpT/5vyN6ULe//nvDytG1gxXQzfWfOTYWavAYCna0gQRlwMvDtJFHe9r
         J6QkwxZuYYW2QcWnWAjL6YVO/+6WPHuCJMB9ncvDMH5MOgoZKmU6+tOVXOCOMZ/wP1tc
         0Ze3egxOuCMxdsIuCGhQ/1d2IccoGU3yf8aUk4cPmsprrjISsCuXmmMe8VdAefyCG+rO
         kFz884E5AgDAzdfwzR2qJHDO6Z3w+k0Ng4yfzgOhSYXdTNzqu6dweOMVwVx2Y+BFqUv3
         QPOg==
X-Gm-Message-State: APuU4Z9IzWxEDoGNvzxbfvSenEg7LEwRyMRAgHx1A4KVWiJEsTivh5MV
	LlyYR3vUHkmicQ2nx/NxAjZdyTGdOXIaKA/x1tQ+Dr05mYWUCqRzNNloIW8fkxAjt2/HXqySqeT
	vKjNt4Y1sKo2umWSvThb2RqwEff8VSb+YxP54X8KDic3ilLxsAxRglns7gA==
X-Gm-Gg: AZFdTZczqrGEuzuMO6oLtH+JauASGk+nxoFUltJvPaZEFBhxOhnRNe1RYVjmU4G+BKq
	CAJ5X9RiO3eBMQCi8lgQfOA7L15CSbzt8mu6o1TSciKkXAXl6wHGTS3gd/JLc+9DP3rmKp5vcLt
	XsToRfxkT+gYJaCCRCn8rRGwOjL9KPo3HdFl+D3Qdo7LZ24MZpibxh2DXiay/RdsamEUwsieG7G
	nMYhD9QfhSl9gkHYrPKBSps95jEgUI7F3ucyRhNkSYnkq/vKlafvDcIvxjL4GagmmOQHaAyIHMu
	Rl+w5ZfWwJSnbBgplFiIqq4kQSxnsIkiHs+CcRsdFuviYezYS1jKG6UkhoedUJzJxRMyVl6HEzW
	Cxl1SKFKeFYpyyJoXrTJjnxotoc9qvhWwjxOwZU1Vwq2+lGdGs/ixisCy5ATWmRf3hYJPHzODVs
	66hSnXajva3xE=
X-Received: by 2002:a05:6808:4f60:b0:56e:58f5:3472 with SMTP id
 5614622812f47-57f93e42f80mr1388312b6e.51.1796791647058; Tue, 08 Dec 2026
 20:47:27 -0800 (PST)
X-Mailing-List: linux1394@lists.linux.dev
List-Id: <linux1394.lists.linux.dev>
List-Post: <mailto:linux1394@lists.linux.dev>
List-Help: <mailto:linux1394+help@lists.linux.dev>
List-Subscribe: <mailto:linux1394+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux1394+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux1394+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Chris Hoy Poy <choypoy@linuxfoundation.org>
Date: Wed, 9 Dec 2026 12:47:15 +0800
X-Gm-Features: Aa3M54qGwOrck52NEd8wqyVXcZ7xmH6wp36dyno2qaEYpVImYsYmjSth3jhC-O8
Message-ID: <CAKkv+gwN1ZmnR3ComPd-_ALS--gcLqNwu4T2P37JvoXxVjSe+Q@mail.gmail.com>
Subject: Initial test
To: linux1394@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Please ignore, initial test for archive systems.

Chris Hoy Poy
Senior Systems Engineer
Core Projects
The Linux Foundation
Perth, Western Australia (GMT:+8)
