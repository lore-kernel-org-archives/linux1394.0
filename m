Date: Thu, 2 May 2024 21:13:27 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: Security issue in linux/drivers/firewire/nosy.c
Message-ID: <20240502121327.GB121265@workstation.local>
References: <CAFK=-gY++P_fUyEz36CE8U7qER2_ebJMTkb6-d4Ts6XpcHBzaQ@mail.gmail.com>
 <b260bb9c-edf8-4bfd-8a3f-2257f31bc9ee@app.fastmail.com>
 <CAFK=-gZm4iOVJKi7_1UVx2vMwFZmKs54vbXVowbqnoAiBZfZUQ@mail.gmail.com>
 <20240418084446.GA16391@workstation.local>
 <CAFK=-ga9SgK_GV_2f5Qvo+7MibJFtJy=kjWPu2rRynx1jn3QWQ@mail.gmail.com>
 <CAFK=-gaim8OL6mzJAnU9CBcweY7H+YRebfVCO1vz6iZhERh3vg@mail.gmail.com>
 <20240429094221.GC709071@workstation.local>
 <CAFK=-gap9RTG-5yJit8CFTHh4TV1Zk3svXEa-78c4zjnWvyN7w@mail.gmail.com>
MIME-Version: 1.0
In-Reply-To: <CAFK=-gap9RTG-5yJit8CFTHh4TV1Zk3svXEa-78c4zjnWvyN7w@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Thanassis Avgerinos <thanassis.avgerinos@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Hi,

On Wed, May 01, 2024 at 11:17:44AM -0400, Thanassis Avgerinos wrote:
> Perfect, thank you for the update and getting the fix in Takashi!
> 
> Who would be the right person to contact to get a CVE number for this issue
> and track remediation downstream?

I'm sorry but I scarcely know the CVE process in kernel development. I
think that the entry point is to refer to documentation about it[1],
recently added to kernel tree.

Jonathan Corbet wrote an article about the kernel CNA[2]. It would be a
good resource to you.

[1] https://docs.kernel.org/process/cve.html
[2] https://lwn.net/Articles/961978/


Regards

Takashi Sakamoto



