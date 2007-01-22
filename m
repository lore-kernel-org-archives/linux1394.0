Message-ID: <45B52240.6010409@s5r6.in-berlin.de>
Date: Mon, 22 Jan 2007 21:44:48 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [-mm patch] drivers/firewire/: cleanups
References: <20070111222627.66bb75ab.akpm@osdl.org>
	<20070122181736.GU9093@stusta.de> <45B51369.1060408@redhat.com>
	<20070122200423.GA9093@stusta.de> <45B518E4.5040104@redhat.com>
In-Reply-To: <45B518E4.5040104@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, Adrian Bunk <bunk@stusta.de>

>>> Adrian Bunk wrote:
>>>> This patch contains the following cleanups:
>>>> - "extern inline" -> "static inline"
>>>> - fw-topology.c: make struct fw_node_create static

Committed to linux1394-2.6.git.
-- 
Stefan Richter
-=====-=-=== ---= =-==-
http://arcgraph.de/sr/



