Message-ID: <4696B29A.4060001@s5r6.in-berlin.de>
Date: Fri, 13 Jul 2007 01:00:42 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: fix "scheduling while atomic"
References: <tkrat.596fae7af8b3f7c1@s5r6.in-berlin.de>
In-Reply-To: <tkrat.596fae7af8b3f7c1@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

> context_stop is called by bus_reset_tasklet, among else.

http://bugzilla.kernel.org/show_bug.cgi?id=8735
-- 
Stefan Richter
-=====-=-=== -=== -==-=
http://arcgraph.de/sr/



