Message-ID: <484A3C50.4090905@s5r6.in-berlin.de>
Date: Sat, 07 Jun 2008 09:44:16 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] firewire: Try #2: add support for ISO resource management
References: <20080605153131.GA24375@redhat.com>
	<48487D14.3090709@s5r6.in-berlin.de>
	<48488587.4000304@s5r6.in-berlin.de>
	<48497545.90408@s5r6.in-berlin.de>
In-Reply-To: <48497545.90408@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net, zaitcev@redhat.com

I wrote:
> I have a different model in mind:
> 
> A "managed isochronous resource" (managed = to be reallocated by the 
> kernel, and deallocated by the kernel on close(), maybe there is a 
> better term than "managed")

Perhaps "tracked isochronous resource".

[...]
> I am not sure whether we should implement isochronous resources which 
> are to be auto-reallocated but not freed on close().  We would need a 
> meta-client which has ownership of these iso resources; and the 
> bandwidth allocations of this meta resource would have to be treated 
> quite differently from usual managed isochronous resources of real clients.

I.e. it would be tracked per card instead of per client.  I tend to the 
opinion that the kernel should _not_ offer this.

> Much less of a problem would be one-shot allocations and deallocations 
> of iso channels and bandwidth which are not reallocated by the kernel.

I.e. "untracked iso resources".
-- 
Stefan Richter
-=====-==--- -==- --===
http://arcgraph.de/sr/



