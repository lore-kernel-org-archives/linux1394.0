Date: Sun, 27 May 2012 12:51:22 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: ohci: lazy bus time initialization
Message-ID: <20120527125122.2cc1d548@stein>
In-Reply-To: <4FBE6FEF.7020805@ladisch.de>
References: <4F7ACD74.8000206@free-h.org> <20120406094945.3458772d@stein>
	<CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>
	<4F847673.6050709@free-h.org> <20120410220811.083f5e34@stein>
	<20120410222509.441742aa@stein> <4F8D8AFC.2060904@free-h.org>
	<20120417221519.3c80385d@stein> <4F8DD20E.1060005@canonical.com>
	<20120417235524.2ab17063@stein> <4F8E8B7E.7010900@free-h.org>
	<4F917B77.9000107@canonical.com> <20120420213847.473d651c@stein>
	<4F936E74.8040102@canonical.com> <4F93E3CF.4050409@ladisch.de>
	<4F978FF1.1060609@canonical.com> <20120430105412.59db86aa@stein>
	<4F9E9AF2.9080703@ladisch.de>
	<4fa1ffcd.zjOmnJ/ux7HuTqoX%ayan.george@canonical.com>
	<4FA3780D.9090305@ladisch.de> <20120524083641.5b6e9506@stein>
	<4FBE6FEF.7020805@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sf.net

On May 24 Clemens Ladisch wrote:
> The Bus_Time CSR is virtually never used, so we can avoid burning CPU in
> interrupt context for 1 or 3 IsochronousCycleTimer accesses every minute
> by not tracking the bus time until the CSR is actually accessed for the
> first time.

Committed to linux1394.git.
-- 
Stefan Richter
-=====-===-- -=-= ==-==
http://arcgraph.de/sr/

