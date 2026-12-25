//! Library code for the hello_rust application.

pub fn add(a: i32, b: i32) -> i32 {
    a + b
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    #[allow(non_snake_case)]
    fn BasicAddition() {
        assert_eq!(add(2, 3), 5);
    }
}
