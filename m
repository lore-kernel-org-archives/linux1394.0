Subject: Re: Dynamic ConfigROM, new algorithm
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <200306191008.07248.fgretief@sun.ac.za>
References: <200306171023.51024.fgretief@sun.ac.za>
	<200306181957.29545.fgretief@sun.ac.za> <1055960208.6045.7048.camel@stevek>
	 <200306191008.07248.fgretief@sun.ac.za>
Message-Id: <1056040780.6044.7100.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 09:40:15 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Francois Retief <fgretief@sun.ac.za>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-06-19 at 01:08, Francois Retief wrote:
> The csr1212_key_id_type_map  array should be moved to csr1212.c.  In my test 
> program the compiler complain about the same variable being defined in 
> multiple places.   The array is used internally by the csr1212 code and 
> should not be visible to the user.  

You're probably right about moving the map to the .c file.  I can't
think of any other code that would use it.

> 
> The csr1212_create_csr() function fails with a segfault.  The problem is the 
> "csr->root_kv = csr1212_new_directory(0);" statement.  The parameter key=0 is 
> reserved (see csr1212_key_id_type_map) and it will return a NULL pointer.  
> You don't check the return value. I suggest you change the key to 
> CSR1212_VENDOR.  This key is allowed to have a directory entry and since we 
> don't use the root's key anyway, the value can be arbitrary.

Oops.  Using CSR1212_VENDOR is probably as good a solution as any.

> 
> The csr1212_generate_csr_image() function goes into an infinite loop.  I 
> traced the offending statement to somewhere in the "case CSR1212_DIRECTORY:" 
> of the first list_for_each_entry loop.   Since you are working on the 
> generate function, I did not look into it further.

I try to look into that this afternoon.

> 
> In csr1212_create_csr(...), why do you need to split the bus_info block into 
> two parts?  Is that not overcomplicating it a bit?  The bus_info block is bus 
> dependent, thus the csr1212 code should copy it verbatim.  The IEEE 1212 spec 
> only define the first 4 bytes to be the bus name.  There might be busses 
> without an EUI or even busses with different lengths of EUI.  The spec only 
> gives an suggestion about the EUI.  

Actually, I believe the EUI will always be 64 bits.  In fact the EUI
field in the bus info block is actually called "eui_64".  There is also
an EUI leaf defined and the data size of that leaf is 2 quadlets.

We could make the bus info block just one arbitrary quadlet array.  The
csr1212 code doesn't really care about the EUI anyway.  The bus code
what cares about the EUI.

> 
> I propose that we keep the bus_info block as one memory block and keep a 
> separate copy of the EUI.  We can thus simplify the function to:
> ... csr1212_create_csr(u64 eui, u32 *bus_info_blk, size_t bus_info_len);
> 
> We can extract the bus name from the first 4 bytes of the block (if needed).
> Outside csr1212, the bus-dependent code can keep a single structure and just 
> pass a pointer, instead of supplying the different pieces of the block.
> 
> 
> Last question. In the csr1212_attach_keyval_to_directory() function, you 
> create duplicate immediate keyval entries.  Can you please explain it for me?

That would be a brain fart on my part.  I coded up the attach function
before I figured out the details of the generate function.  At that
time, I was thinking that immediate values needed to be duplicated. 
I'll be taking out the duplication stuff.

Thanks for looking this stuff over.
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




