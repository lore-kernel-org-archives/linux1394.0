Message-Id: <200210271931.g9RJVJlf007752@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: RFC, patch: ignore "inactive" link
In-Reply-To: <8765vomyim.fsf@enki.rimspace.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 27 11:32:02 2002
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: daniel@rimspace.net

On 27 Oct, Daniel Pittman wrote:
>> Before you load other 1394 drivers, do a "modprobe ieee1394
>> ignore_inactive_link=1". 
> 
> ...unless someone has made the kernel support module parameters for
> built in code, I would like to have some other way of specifying this to
> the ieee1394 layer, please.
> 
> I really don't like using modules unless I have to,

Common forms to tune kernel components are
- patches to the source, buried in obscure mailinglist archives
- /* #define something */ in the source to pull it out if needed
- #defines to be set in the kernel config menu
- kernel command line parameters
- module load parameters
- life tunables accessible through device files
- life tunables in writeable parts of the /proc interface

On second thought, I think my proposal of another module load
parameter is too much care for what momentarily seems to be a
very limited number of available 1394 devices. The second
approach, an inactive #define somewhere on top of nodemgr.c could
be more appropriate here.

(OTOH, a #define limits the flexibility of kernels that are
distributed in binary form. We should not forget that tasks like
kernel configuration + installation in their current form impose
too much uncertainty and frustration on most of potential Linux
users.)
-- 
Stefan Richter
-=====-=--=- =-=- ==-==
http://arcgraph.de/sr/




