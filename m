From: Francois Retief <fgretief@sun.ac.za>
Subject: Re: Dynamic ConfigROM, new algorithm
References: <200306171023.51024.fgretief@sun.ac.za> <200306181957.29545.fgretief@sun.ac.za> <1055960208.6045.7048.camel@stevek>
In-Reply-To: <1055960208.6045.7048.camel@stevek>
MIME-Version: 1.0
Message-Id: <200306191008.07248.fgretief@sun.ac.za>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 01:10:48 2003
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: linux1394-devel@lists.sourceforge.net

Hello Steve,

On Wednesday 18 June 2003 20:16, Steve wrote:
> On Wed, 2003-06-18 at 10:57, Francois Retief wrote:
> > I have a bit of difficulty with keeping my SVN repo. up to date.  The svn
> > client Ben supplies, does not work on my machines. Something about
>
> I have a similar problem with Ben's clients (no offense), it has
> something to do with glibc versions I think.  If you're running RedHat
> 7.x or 8.0 try the RPMs on subversion.tigris.org.  They work great.
> There's also packages there for other popular distributions as well.

As luck would have it, I am running RH9.0.   They messed up 9.0 quite badly, 
so I will have to compile my own SVN client (again ;-).  Just a word of 
advice, skip RH9.0 if you can. Gives way to much problems for my taste.


I quickly tested your csr1212 code (svn 962) last night.  Not finished yet, 
but here is a couple of suggestions.  

The csr1212_key_id_type_map  array should be moved to csr1212.c.  In my test 
program the compiler complain about the same variable being defined in 
multiple places.   The array is used internally by the csr1212 code and 
should not be visible to the user.  

The csr1212_create_csr() function fails with a segfault.  The problem is the 
"csr->root_kv = csr1212_new_directory(0);" statement.  The parameter key=0 is 
reserved (see csr1212_key_id_type_map) and it will return a NULL pointer.  
You don't check the return value. I suggest you change the key to 
CSR1212_VENDOR.  This key is allowed to have a directory entry and since we 
don't use the root's key anyway, the value can be arbitrary.

The csr1212_generate_csr_image() function goes into an infinite loop.  I 
traced the offending statement to somewhere in the "case CSR1212_DIRECTORY:" 
of the first list_for_each_entry loop.   Since you are working on the 
generate function, I did not look into it further.

In csr1212_create_csr(...), why do you need to split the bus_info block into 
two parts?  Is that not overcomplicating it a bit?  The bus_info block is bus 
dependent, thus the csr1212 code should copy it verbatim.  The IEEE 1212 spec 
only define the first 4 bytes to be the bus name.  There might be busses 
without an EUI or even busses with different lengths of EUI.  The spec only 
gives an suggestion about the EUI.  

I propose that we keep the bus_info block as one memory block and keep a 
separate copy of the EUI.  We can thus simplify the function to:
... csr1212_create_csr(u64 eui, u32 *bus_info_blk, size_t bus_info_len);

We can extract the bus name from the first 4 bytes of the block (if needed).
Outside csr1212, the bus-dependent code can keep a single structure and just 
pass a pointer, instead of supplying the different pieces of the block.


Last question. In the csr1212_attach_keyval_to_directory() function, you 
create duplicate immediate keyval entries.  Can you please explain it for me?


Cheers
  Francois Retief

-- 
Francois Retief
Tel. (021) 808-4472
http://www.esl.ee.sun.ac.za
ESL, Dept. E&E Engineering
Stellenbosch University




