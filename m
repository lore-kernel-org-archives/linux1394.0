Subject: Re: csr1212 patch
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <200306260946.44358.fgretief@sun.ac.za>
References: <200306260946.44358.fgretief@sun.ac.za>
Message-Id: <1056650190.9714.7810.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 26 10:57:15 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Francois Retief <fgretief@sun.ac.za>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-06-26 at 00:46, Francois Retief wrote:
> Hello Steve,
> 
> Here is a patch that add functions for creating minimal-ASCII string leafs,  
> keyword leafs, unit and feature directories.    The first two check that the 
> strings conform to the IEEE 1212 specification.  The last two create 
> directories and add mandatory keyval entries.   The patch is against svn 968.

Thanks.  I'll add the new keyword leaf code and the string descriptor. 
I'm probably going to leave out the new unit directory and new feature
directory functions.  My reasoning is that I think it'll be easier to
associate a descriptor entry with the spec_id, spec_ver, etc. if done
manually, rather than using the new unit/feature directory and then
traversing through the entries to find the the correct entry to
associate a descriptor to.  Another thing is that the new unit/feature
directory function don't handle failures from the function
csr1212_new_immediate().

As an example of what I mean by easier, compare the follow code snippets
using IP 1394 values from RFC 2734:

unit_dir = csr1212_new_directory(CSR1212_KV_ID_UNIT);
spec_id_kv = csr1212_new_immediate(CSR1212_KV_ID_SPECIFIER_ID, 0x00005e);
spec_id_desc_kv = csr1212_new_string_descriptor_leaf("IANA");
csr1212_associate_keyval(spec_id_kv, spec_id_desc_kv);
csr1212_attach_keyval_to_directory(unit_dir, spec_kv);
ver_kv = csr1212_new_immediate(CSR1212_KV_ID_SPECIFIER_ID, 0x000001);
ver_desc_kv = csr1212_new_string_descriptor_leaf("IPv4");
csr1212_associate_keyval(ver_kv, ver_desc_kv);
csr1212_attach_keyval_to_directory(unit_dir, ver_kv);

vs.

unit_dir = csr1212_new_unit_directory(0x00005e, 0x000001
				      0, /* don't want model */
				      NULL);
csr1212_for_each_dir_entry(csr, kv, unit_dir, pos) {
	if (kv->key.id == CSR1212_KV_ID_SPECIFIER_ID) {
		spec_id_desc_kv = csr1212_new_string_descriptor_leaf("IANA");
		csr1212_associate_keyval(spec_id_kv, spec_id_desc_kv);
	} else if (kv->key.id == CSR1212_KV_ID_VERSION) {
		spec_id_desc_kv = csr1212_new_string_descriptor_leaf("IPv4");
		csr1212_associate_keyval(spec_id_kv, spec_id_desc_kv);
	} else if (kv->key.id == CSR1212_KV_ID_MODEL) {
		csr1212_destroy_keyval(unit_dir, kv);
	}
}

Personally, I think the first example is more straight forward.  Yes, it
is possible that a user of csr1212 can create a unit directory that is
missing mandatory fields, but even so, it will not break the csr1212
code.

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




