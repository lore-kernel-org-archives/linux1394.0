From: Manish Singh <manish.singh@oracle.com>
Subject: Re: SBP-2 target implementation
Message-ID: <20050609205434.GA6845@ca-server1.us.oracle.com>
Reply-To: Manish Singh <manish.singh@oracle.com>
References: <5b45756a0506091219539cb86b@mail.gmail.com>
Mime-Version: 1.0
In-Reply-To: <5b45756a0506091219539cb86b@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun  9 13:56:12 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hani Mustafa <hani.mustafa@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Jun 09, 2005 at 10:19:49PM +0300, Hani Mustafa wrote:
> Hello folks!
> 
> I have implemented an SBP-2 target (minus task management) on linux.

Cool! I started a similar project a while back:

http://oss.oracle.com/projects/endpoint/

It's sort of orphaned right now, since I haven't had time to work on it
for a while.

> 1) How should the configuration interface look like? 
> There are however some issues that I'm not sure how to go about:
> 
> Right now, it only supports scsi devices but it should at some point
> in time support ATA via libata. There could be a sysctl directory with
> all the supported devices (initially zeroed out), and can then be
> enabled in run-time.

I'd recommend making a text configuration file with some format, and
some program that will parse that and configure your driver
appropriately. If you do that, you can change the actual configuration
mechanism without making users have to change thier configuration file.

For a config file format, keep it simple. You may be able to use the
same format as I did:

http://oss.oracle.com/projects/endpoint/src/trunk/docs/sample-endpoint.conf

As for the configuration mechanism, I'd recommend configfs:

http://marc.theaimsgroup.com/?l=linux-kernel&m=111255840024921&w=2

which currently lives in OCFS2:

http://oss.oracle.com/projects/ocfs2/

It's a pretty handy way of doing user driven configuration of kernel
stuff. 

Having done worked on a similar project, I'm curious as to the reasons
why you chose to do it in kernel space. My implementation is in
userspace, and though it suffers from some performance issues, it didn't
seem like something that couldn't be overcome with some api extensions
to libraw1394.

Also, does your implementation support multiple simultaneous logins?

-Manish



