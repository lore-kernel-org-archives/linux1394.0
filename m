Subject: Re: Camera sync
From: Damien Douxchamps <damien@douxchamps.net>
In-Reply-To: <Pine.LNX.4.58.0502101304480.26004@indigo.cs.yorku.ca>
References: <Pine.LNX.4.58.0502101304480.26004@indigo.cs.yorku.ca>
Message-Id: <1108100498.1825.4.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 10 21:45:23 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Hi Andrew,

On Thu, 2005-02-10 at 13:07 -0500, Andrew Hogue wrote:
> Hi all,
> 
> I was just wondering if you could give me more insight as to how firewire
> cameras are synchronized on the bus?
> 
> Lets say 3 cameras are on the bus, does the hardware ensure that the
> current captured frames from all cameras are the same instant in time?
> 
> How accurate is the synchronization and what is the easiest way to test
> the sync?

The cameras are in general _not_ synchronised. To sync cameras you can:

- get cameras that do auto-sync, like some Point Grey cameras.
- use external triggering
- use the "broadcast" address when starting ISO.

Damien

-- 
  _    Damien 'Takahara' Douxchamps
 ('-   Post-doctoral investigator
 //\   Image Processing Group, Nara Institute of Science and Technology
 V_/_  http://chihara.aist-nara.ac.jp/





