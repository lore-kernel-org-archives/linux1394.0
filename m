Subject: Re: Dynamic ConfigROM Support
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <200306040845.29547.fgretief@sun.ac.za>
References: <E19N8nD-0007AP-00@sc8-sf-list2.sourceforge.net>
	<200306031407.31908.fgretief@sun.ac.za> <1054656328.5718.333.camel@stevek> 
	<200306040845.29547.fgretief@sun.ac.za>
Message-Id: <1054752086.6044.120.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun  4 12:18:05 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Francois Retief <fgretief@sun.ac.za>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Tue, 2003-06-03 at 23:45, Francois Retief wrote:
> The attached files are a proof of concept for ConfigROM management. 
> It has not been integrated into linux1394 yet. Will do that shortly.  
> I would really like some comments about the code and what features 
> could be added.

Thanks, for the code.  At first glance, it looks to be a promising
start.  (A fortunate change of scheduling has allowed me the time to
look at this in greater detail.)  Some of the things you did are similar
to what I was thinking of.

A few things to note (some of them are just nitpicking):

- IEEE 1212 is not used exclusively for IEEE 1394.  There should be a
method for a bus to register itself as a bus that uses IEEE 1212.  The
bus would provide the data that goes into the bus information block and
any bus dependent data during the registration process.

- Kernel code generally uses "struct foo" rather than "typedef struct
foo foo_t".

- The kernel uses "u8", "u16", "u32", etc., rather than "uint8_t", etc.

- Need to be careful with names as well.  You define CR_KEY_FEATURE as
0x1A and CR_KEY_FEATURE_DIR as the same number.  Either include the key
type number (3 for directories) in the number assigned to the key name
(e.g., #define CR_KEY_FEATURE_DIR 0xDA), or omit the _DIR version and
explicitly use the key type names (e.g., CR_TYPE_DIRECTORY).

- Personally, I prefer the csr1212 for the naming (similar to Ben's
p1212).  I believe the "P" in an IEEE spec is used to indicate
preliminary.  IEEE 1212 is a standard for "Control and Status
Registers".

An issue that needs to be addressed is to what extent should this code
go to prevent the creation of an invalid CSR directory structure.  Many
of the entries in a directory are position and context dependent.  For
example, a descriptor leaf describes in a human understandable form
(either as a text string or a graphic icon) the preceding directory
entry.

If an entry that a descriptor is associated with gets deleted, how
should the descriptor be handled?  Should the CSR 1212 code
automatically delete associated descriptors?  Should the bus code that
is deleting the entry be required to search for the appropriate
descriptor, ensure that it's referencing the correct descriptor with a
memcmp(), and delete it itself?

If nobody has any objections, I'll make branch this afternoon (based off
2.4 because that's easier for me to work with) and put these files in
there with the name csr1212.[ch].  If someone has a better name
suggestion, I am open.

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




