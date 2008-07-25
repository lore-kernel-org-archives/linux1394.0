Date: Fri, 25 Jul 2008 19:51:27 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [patch v2] fw_send_request_sync()
In-Reply-To: <48832DA5.9040308@s5r6.in-berlin.de>
Message-ID: <tkrat.44ff3c3f5470cf39@s5r6.in-berlin.de>
References: <20080717194730.GA30531@redhat.com>
	<487FCC5F.1030804@s5r6.in-berlin.de>
	<tkrat.3ed174005422d656@s5r6.in-berlin.de>
	<48832DA5.9040308@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> I wrote:
>> +	*data = be32_to_cpu((__be32)*data);

> 	*data = be32_to_cpu(*(__be32 *)data);

	be32_to_cpus(data);
-- 
Stefan Richter
-=====-==--- -=== ==--=
http://arcgraph.de/sr/




