Message-Id: <200402011244.i11CiK6k005569@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: raw1394 bandwidth allocation
In-Reply-To: <401CEEC8.40704@informatik.uni-bremen.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  1 04:45:01 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On  1 Feb, Arne Caspari wrote:
> Why should an user think that suspending an application is wrong in some 
> situation?

Why should he know what suspension of a process is and how to
accomplish it?

>> And regarding buggy applications that hang or crash: This looks
>> like quite a weak reason to put application functionality into
>> the kernel just for user's comfort. :-)
> 
> Why? This is like saying: "Lets remove the memory management from the 
> kernel which seperates address space between applications since this 
> code is only for buggy applications!"

1st, separated (and thereby protected) memory adress spaces are
a bit more useful than just to limit the damage done by buggy
applications. 2nd, a better comparison would be one to
allocation/ deallocation of memory space, not a comparison to
separation of memory address space. Is the way how re-/ de-
allocations are conducted specific to certain applications or are
there general reqirements by many or even all types of
applications?

The question is, how much knowledge about the application's
desired policy is required to decide about "automatic" re-
allocation of bandwith (more precisely, re-allocation by the
kernel instead of a user space lib)? If there is little extra
kernel complexity involved *and* if application-specific policy
is still controlled outside of the kernel, nothing speaks against
this functionality in the kernel as far as I understand.
-- 
Stefan Richter
-=====-=-=-- --=- ----=
http://arcgraph.de/sr/




