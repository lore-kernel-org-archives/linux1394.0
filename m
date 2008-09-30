Message-ID: <48E241A4.5090205@s5r6.in-berlin.de>
Date: Tue, 30 Sep 2008 17:11:32 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: subject: bug-report: get no handle with libraw1394
References: <20080930102145.GA16635@till>
In-Reply-To: <20080930102145.GA16635@till>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Olaf Till wrote:
> -- Linux-kernel version: 2.6.18-6-amd64 (Debian stable)

Do you run 32bit libraw1394 (and 32bit client programs) on the 64bit
kernel?  If yes, you need kernel 2.6.23 or later due to 32bit
compatibility bugs in the raw1394 driver in 64bit kernels.
-- 
Stefan Richter
-=====-==--- =--= ====-
http://arcgraph.de/sr/



